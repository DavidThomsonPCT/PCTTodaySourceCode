inherited frmCompanyOptions: TfrmCompanyOptions
  Left = 2104
  Top = 53
  Caption = 'Company Options'
  ClientHeight = 794
  ClientWidth = 1789
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1807
  ExplicitHeight = 855
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 775
    Width = 1789
    ExplicitTop = 775
    ExplicitWidth = 1789
  end
  object grdCompanyOptions: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1789
    Height = 734
    Align = alClient
    TabOrder = 1
    object tvCompanyOptions: TcxGridDBTableView
      OnCellDblClick = tvCompanyOptionsCellDblClick
      OnEditing = tvCompanyOptionsEditing
      DataController.DataSource = dsOptions
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'OptionID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvCompanyOptionsOptionCode
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvCompanyOptionsSelectedOptionsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvCompanyOptionsBuilderOptionsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvCompanyOptionsProjectOptionsCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvCompanyOptionsOptionCode
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCompanyOptionsSelectedOptionsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCompanyOptionsBuilderOptionsCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCompanyOptionsProjectOptionsCount
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.Content = dmCompanyOptions.styOption
      Styles.ContentOdd = dmCompanyOptions.styOddRow
      OnCustomDrawColumnHeader = tvCompanyOptionsCustomDrawColumnHeader
      object tvCompanyOptionsOptionID: TcxGridDBColumn
        Caption = 'Option ID'
        DataBinding.FieldName = 'OptionID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsCategoriesID: TcxGridDBColumn
        Caption = 'Cates. ID'
        DataBinding.FieldName = 'CategoriesID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsLevelID: TcxGridDBColumn
        Caption = 'Level ID'
        DataBinding.FieldName = 'LevelID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsGeneralCategoryID: TcxGridDBColumn
        Caption = 'General Cate. ID'
        DataBinding.FieldName = 'GeneralCategoryID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsGeneralCategory: TcxGridDBColumn
        Caption = 'General Category'
        DataBinding.FieldName = 'GeneralCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmCompanyOptions.styGeneral
        Width = 200
      end
      object tvCompanyOptionsGeneralSort: TcxGridDBColumn
        Caption = 'General Cate. Sort'
        DataBinding.FieldName = 'GeneralSort'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsMainCategoryID: TcxGridDBColumn
        Caption = 'Main Cate. ID'
        DataBinding.FieldName = 'MainCategoryID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsMainCategory: TcxGridDBColumn
        Caption = 'Main Category'
        DataBinding.FieldName = 'MainCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmCompanyOptions.styMain
        Width = 200
      end
      object tvCompanyOptionsMainSort: TcxGridDBColumn
        Caption = 'Main Cate. Sort'
        DataBinding.FieldName = 'MainSort'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsPMSortOrder: TcxGridDBColumn
        Caption = 'Process Sort Order'
        DataBinding.FieldName = 'PMSortOrder'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsSelectorSortOrder: TcxGridDBColumn
        Caption = 'Selector Sort Order'
        DataBinding.FieldName = 'SelectorSortOrder'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsSubCategoryID: TcxGridDBColumn
        Caption = 'Sub Category ID'
        DataBinding.FieldName = 'SubCategoryID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsSubCategory: TcxGridDBColumn
        Caption = 'Sub Category'
        DataBinding.FieldName = 'SubCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmCompanyOptions.stySub
        Width = 200
      end
      object tvCompanyOptionsSubSort: TcxGridDBColumn
        Caption = 'Sub Cate. Sort'
        DataBinding.FieldName = 'SubSort'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsOptionCode: TcxGridDBColumn
        Caption = 'Option Code'
        DataBinding.FieldName = 'OptionCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCompanyOptionsDescription: TcxGridDBColumn
        Caption = 'Option Descripition'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvCompanyOptionsInactiveDate: TcxGridDBColumn
        Caption = 'Inactive Date'
        DataBinding.FieldName = 'InactiveDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCompanyOptionsPurpose: TcxGridDBColumn
        DataBinding.FieldName = 'Purpose'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 542
      end
      object tvCompanyOptionsSelectedOptionsCount: TcxGridDBColumn
        Caption = 'Selected Options Count'
        DataBinding.FieldName = 'SelectedOptionsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsProjectOptionsCount: TcxGridDBColumn
        Caption = 'Project Options Count'
        DataBinding.FieldName = 'ProjectOptionsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCompanyOptionsBuilderOptionsCount: TcxGridDBColumn
        Caption = 'Builder Options Count'
        DataBinding.FieldName = 'BuilderOptionsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvCompanyOptions: TcxGridLevel
      GridView = tvCompanyOptions
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1789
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
      Images = dmCompanyOptions.imgList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCompanyOptions
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCompanyOptions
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
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 5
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
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCompanyOptions
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCompanyOptions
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
        ImageIndex = 12
        OnClick = btnExcelClick
      end
    end
    object btnAdd: TButton
      Left = 432
      Top = 8
      Width = 89
      Height = 25
      Caption = 'Add Option'
      TabOrder = 1
      OnClick = btnAddClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 402
    Top = 172
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 439
    Top = 172
  end
  inherited tmrCheckUpdate: TTimer
    Left = 366
    Top = 172
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 475
    Top = 172
  end
  object dsOptions: TDataSource
    DataSet = qryOptions
    Left = 112
    Top = 352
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
    Left = 512
    Top = 172
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdCompanyOptions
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
      ReportDocument.CreationDate = 45765.306867025470000000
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
  object qryOptions: TFDQuery
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT O.ID AS OptionID'
      #9',O.OptionCode'
      #9',O.Description'
      #9',O.CategoriesID'
      #9',O.InactiveDate'
      #9',O.Purpose'
      #9',AC.GeneralCategoryID'
      #9',GC.Description AS GeneralCategory'
      #9',GC.GeneralSort'
      #9',AC.MainCategoryID'
      #9',OC.Description AS MainCategory'
      #9',OC.MainSort'
      #9',OC.PMSortOrder'
      #9',OC.SelectorSortOrder'
      #9',AC.SubCategoryID'
      #9',SC.Description AS SubCategory'
      #9',SC.SubSort'
      #9',(SELECT COUNT(*) '
      #9'  FROM CompanyOptions.dbo.LotOptions LO'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = LO.' +
        'ProjectOptionsID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.' +
        'BuilderOptionsID'
      
        #9#9'LEFT OUTER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V' +
        '.JobID = LO.JobID'
      
        #9'  WHERE BO.OptionID = O.ID AND V.FinalVersionDate IS NOT NULL )' +
        ' AS SelectedOptionsCount'
      #9',(SELECT COUNT(*) '
      #9'  FROM CompanyOptions.dbo.ProjectOptions PO '
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.' +
        'BuilderOptionsID'
      #9'  WHERE BO.OptionID = O.ID) AS ProjectOptionsCount'
      #9',(SELECT COUNT(*) '
      #9'  FROM CompanyOptions.dbo.BuilderOptions BO '
      #9'  WHERE BO.OptionID = O.ID) AS BuilderOptionsCount'
      'FROM CompanyOptions.dbo.Options O'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON A' +
        'C.ID = O.CategoriesID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionGeneralCategories GC O' +
        'N GC.ID = AC.GeneralCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionMainCategories OC ON O' +
        'C.ID = AC.MainCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC' +
        '.ID = AC.SubCategoryID')
    Left = 112
    Top = 296
  end
  object pmPeriod: TPopupMenu
    Left = 288
    Top = 386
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
    Grid = grdCompanyOptions
    PopupMenus = <>
    Left = 432
    Top = 273
  end
  object MainMenu1: TMainMenu
    Left = 96
    Top = 200
    object Modules1: TMenuItem
      Caption = 'Modules'
      object AllCategories1: TMenuItem
        Caption = 'All Categories'
        OnClick = AllCategories1Click
      end
      object GeneralCategories1: TMenuItem
        Caption = 'General Categories'
        OnClick = GeneralCategories1Click
      end
      object MainCategories1: TMenuItem
        Caption = 'Main Categories'
        OnClick = MainCategories1Click
      end
      object SubCategories1: TMenuItem
        Caption = 'Sub Categories'
        OnClick = SubCategories1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
    end
  end
end
