inherited frmOptionTakeRateReport: TfrmOptionTakeRateReport
  Left = 2104
  Top = 53
  Caption = 'Option Take Rate Report'
  ClientHeight = 779
  ClientWidth = 1354
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1372
  ExplicitHeight = 820
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 760
    Width = 1354
    ExplicitTop = 760
    ExplicitWidth = 1354
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1354
    Height = 719
    Align = alClient
    TabOrder = 1
    object tvReport: TcxGridDBTableView
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skMax
          Position = spFooter
          Column = tvReportNumberOfUnits
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportSelectedCount
        end
        item
          Format = ',$0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportBuilderPrice
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvReportTakeRate
        end
        item
          Format = ',0'
          Kind = skMax
          Position = spFooter
          Column = tvReportTotalNoOfUnits
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skMax
          Column = tvReportNumberOfUnits
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportSelectedCount
        end
        item
          Format = ',$0;($,0)'
          Kind = skSum
          Column = tvReportBuilderPrice
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvReportTakeRate
        end
        item
          Format = ',0'
          Kind = skMax
          Column = tvReportTotalNoOfUnits
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmOptionTakeRateReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      object tvReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportProgramName: TcxGridDBColumn
        Caption = 'Program Name'
        DataBinding.FieldName = 'ProgramName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportCompanyOptionCode: TcxGridDBColumn
        Caption = 'Company Option Code'
        DataBinding.FieldName = 'CompanyOptionCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportCompanyOptionDescription: TcxGridDBColumn
        Caption = 'Company Option Description'
        DataBinding.FieldName = 'CompanyOptionDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportBuilderOptionCode: TcxGridDBColumn
        Caption = 'Builder Option Code'
        DataBinding.FieldName = 'BuilderOptionCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportProgramOptionCode: TcxGridDBColumn
        Caption = 'Program Option Code'
        DataBinding.FieldName = 'ProgramOptionCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvReportMainCategory: TcxGridDBColumn
        Caption = 'Main Category'
        DataBinding.FieldName = 'MainCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportSubCategory: TcxGridDBColumn
        Caption = 'Sub Category'
        DataBinding.FieldName = 'SubCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 374
      end
      object tvReportProjectOptionsID: TcxGridDBColumn
        Caption = 'Project Options ID'
        DataBinding.FieldName = 'ProjectOptionsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportNumberOfUnits: TcxGridDBColumn
        Caption = 'Selected # of Units'
        DataBinding.FieldName = 'NoOfUnitsSelected'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportTotalNoOfUnits: TcxGridDBColumn
        Caption = 'Total  # of Units'
        DataBinding.FieldName = 'TotalNoOfUnits'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportSelectedCount: TcxGridDBColumn
        Caption = 'Times Selected'
        DataBinding.FieldName = 'SelectedCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportTakeRate: TcxGridDBColumn
        Caption = 'Take Rate'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'([Times Selected]/[Selected # of Units])*100'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0%'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvReportBuilderPrice: TcxGridDBColumn
        Caption = 'Total Upgrade Sold'
        DataBinding.FieldName = 'BuilderPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1354
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOptionTakeRateReport.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
        GridLink = grdReport
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 514
    Top = 596
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 551
    Top = 596
  end
  inherited tmrCheckUpdate: TTimer
    Left = 478
    Top = 596
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 587
    Top = 596
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 376
    Top = 304
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 656
    Top = 596
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 624
    Top = 596
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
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
    Left = 560
    Top = 264
  end
  object qryReport: TFDQuery
    Connection = dmOptionTakeRateReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'PO.ID'
      #9',C.Name AS Builder'
      #9',BP.Description AS ProgramName'
      #9',P.ProjectName'
      #9',O.OptionCode AS CompanyOptionCode'
      #9',O.Description AS CompanyOptionDescription'
      #9',BO.OptionCode AS BuilderOptionCode'
      #9',PO.OptionCode AS ProgramOptionCode'
      #9',MC.Description AS MainCategory'
      #9',SC.Description AS SubCategory'
      #9',PO.Description'
      #9',PO.ID AS ProjectOptionsID'
      #9',PO.ProjectID'
      
        #9',(SELECT SUM(CASE WHEN JD.Part IN ('#39#39', '#39'A'#39') AND ISNULL(PD.Ignor' +
        'eUnitCount,0) = 0 THEN 1 ELSE 0 END)'
      #9'  FROM mpcs.dbo.PCJobData JD'
      #9#9#9'INNER JOIN mpcs.dbo.PCProductionData PD ON PD.JobID = JD.ID'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.Job' +
        'ID = JD.ID AND V.FinalVersionDate IS NOT NULL'
      #9'  WHERE JD.ProjectID = PO.ProjectID) AS NoOfUnitsSelected'
      
        #9',(SELECT SUM(CASE WHEN JD.Part IN ('#39#39', '#39'A'#39') AND ISNULL(PD.Ignor' +
        'eUnitCount,0) = 0 THEN 1 ELSE 0 END)'
      #9'  FROM mpcs.dbo.PCJobData JD'
      #9#9#9'INNER JOIN mpcs.dbo.PCProductionData PD ON PD.JobID = JD.ID'
      #9'  WHERE JD.ProjectID = PO.ProjectID) AS TotalNoOfUnits'
      #9',S.SelectedCount'
      #9',S.BuilderPrice'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      
        ' '#9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.ID ' +
        '= AC.SubCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.ID = BO.P' +
        'rogramID'
      #9'INNER JOIN mpcs.dbo.Contractor C ON C.ID = BP.BuilderID'
      #9'INNER JOIN mpcs.dbo.ProductProjects P ON P.ID = PO.ProjectID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT PO.ProjectID'
      #9#9#9',LO.ProjectOptionsID'
      #9#9#9',COUNT(DISTINCT LO.JobID) AS SelectedCount'
      #9#9#9',SUM(LO.BuilderPrice) AS BuilderPrice'
      #9#9' FROM CompanyOptions.dbo.LotOptions LO'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.Job' +
        'ID = LO.JobID AND V.ID = LO.VersionID AND V.FinalVersionDate IS ' +
        'NOT NULL'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = LO' +
        '.ProjectOptionsID'
      #9#9' GROUP BY PO.ProjectID'
      
        #9#9#9',LO.ProjectOptionsID) S ON S.ProjectID = PO.ProjectID AND S.P' +
        'rojectOptionsID = PO.ID')
    Left = 344
    Top = 304
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 360
    Top = 377
  end
end
