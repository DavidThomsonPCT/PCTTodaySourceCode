inherited frmProductionSelectionsReport: TfrmProductionSelectionsReport
  Left = 2096
  Top = 286
  Caption = 'Production Selections Report'
  ClientHeight = 797
  ClientWidth = 1819
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1837
  ExplicitHeight = 838
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 778
    Width = 1819
    ExplicitTop = 778
    ExplicitWidth = 1819
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1819
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1815
    ClientRectTop = 24
  end
  object grdSelections: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1819
    Height = 713
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvSelections: TcxGridDBTableView
      OnMouseDown = tvSelectionsMouseDown
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dsSelections
      DataController.KeyFieldNames = 'RowID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSelectionsBuilder
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSelectionsCalcPrice
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSelectionsBuilder
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSelectionsCalcPrice
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end>
      DataController.OnCompare = tvSelectionsDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProductionSelectionsReport.styOddRow
      OnCustomDrawColumnHeader = tvSelectionsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvSelectionsCustomDrawGroupCell
      object tvSelectionsUniqueID: TcxGridDBColumn
        DataBinding.FieldName = 'UniqueID'
        Visible = False
        VisibleForCustomization = False
        Width = 65
      end
      object tvSelectionsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSelectionsBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 176
      end
      object tvSelectionsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 168
      end
      object tvSelectionsManagedSelfManaged: TcxGridDBColumn
        Caption = 'Managed / Self Managed'
        DataBinding.FieldName = 'ManagedSelfManaged'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvSelectionsPCTDesigner: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'PCTDesigner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 54
      end
      object tvSelectionsLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 47
      end
      object tvSelectionsPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 46
      end
      object tvSelectionsElevation: TcxGridDBColumn
        DataBinding.FieldName = 'Elevation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc.'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionspd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionspd_BuildSequence: TcxGridDBColumn
        Caption = 'Build Sequence'
        DataBinding.FieldName = 'pd_BuildSequence'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = '0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSelectionsSpecHome: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsCompanyOptionCode: TcxGridDBColumn
        Caption = 'Company Option Code'
        DataBinding.FieldName = 'CompanyOptionCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvSelectionsCompanyOptionDescription: TcxGridDBColumn
        Caption = 'Company Option Description'
        DataBinding.FieldName = 'CompanyOptionDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 166
      end
      object tvSelectionsGeneralCategory: TcxGridDBColumn
        Caption = 'General Category'
        DataBinding.FieldName = 'GeneralCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 106
      end
      object tvSelectionsOptionCategory: TcxGridDBColumn
        Caption = 'Main Category'
        DataBinding.FieldName = 'MainCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
      object tvSelectionsOptionSubCategory: TcxGridDBColumn
        Caption = 'Sub Category'
        DataBinding.FieldName = 'SubCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 116
      end
      object tvSelectionsOptionCode: TcxGridDBColumn
        Caption = 'Option Code'
        DataBinding.FieldName = 'OptionCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsBuilderSubCategory: TcxGridDBColumn
        Caption = 'Builder Sub Category'
        DataBinding.FieldName = 'BuilderSubCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSelectionsFinishApplication: TcxGridDBColumn
        DataBinding.FieldName = 'Application'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderHint = 'Door Finish Application & Hardware Finish Application'
        Width = 95
      end
      object tvSelectionsGroup: TcxGridDBColumn
        DataBinding.FieldName = 'Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderHint = 'Door Finish Group / Hardware Finish Group'
        Width = 95
      end
      object tvSelectionsSmallLarge: TcxGridDBColumn
        Caption = 'Size'
        DataBinding.FieldName = 'SmallLarge'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderHint = 'Hardware Small/Large'
        Width = 95
      end
      object tvSelectionsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 331
      end
      object tvSelectionsCalcPrice: TcxGridDBColumn
        Caption = 'Price'
        DataBinding.FieldName = 'CalcExtPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSelectionsChoice1: TcxGridDBColumn
        Caption = 'Choice 1'
        DataBinding.FieldName = 'Choice1'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSelectionsSKU: TcxGridDBColumn
        DataBinding.FieldName = 'SKU'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSelectionsPartNumber1: TcxGridDBColumn
        Caption = '1st Part #'
        DataBinding.FieldName = 'PartNumber1'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSelectionsPartNumber2: TcxGridDBColumn
        Caption = '2nd Part #'
        DataBinding.FieldName = 'PartNumber2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSelectionsWoodType: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'WoodType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsTerminology: TcxGridDBColumn
        Caption = 'PCT Door Style'
        DataBinding.FieldName = 'Terminology'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvSelectionsChoice2: TcxGridDBColumn
        Caption = 'Choice 2'
        DataBinding.FieldName = 'Choice2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSelectionsQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsLocation: TcxGridDBColumn
        DataBinding.FieldName = 'Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsFinalVersionDate: TcxGridDBColumn
        Caption = 'Final Rev Date'
        DataBinding.FieldName = 'FinalVersionDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsFinalVersionBy: TcxGridDBColumn
        Caption = 'Final Rev By'
        DataBinding.FieldName = 'FinalVersionBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSelectionsProjectOptionsPricingProgramID: TcxGridDBColumn
        Caption = 'Project Options Pricing Program ID'
        DataBinding.FieldName = 'ProjectOptionsPricingProgramID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSelectionsNoOfoptions: TcxGridDBColumn
        Caption = '# of Core Options'
        DataBinding.FieldName = 'NoOfoptions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
    end
    object lvSelections: TcxGridLevel
      GridView = tvSelections
    end
  end
  object Panel1: TPanel [3]
    Left = 0
    Top = 0
    Width = 1819
    Height = 41
    Align = alTop
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 408
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmProductionSelectionsReport.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSelections
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSelections
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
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
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton4: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSelections
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSelections
      end
      object ToolButton3: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnDateRange'
        Enabled = False
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
      object ToolButton5: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 352
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 15
        OnClick = btnExportToExcelClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 409
      Top = 1
      Align = alLeft
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorY = 21
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 631
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 664
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 598
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 764
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 730
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSelections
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
        '[Date & Time Printed][Page #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Bid Follow Up Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45741.463721851850000000
      ReportTitle.Font.Charset = DEFAULT_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -16
      ReportTitle.Font.Name = 'Times New Roman'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSelections
    PopupMenus = <>
    Left = 241
    Top = 268
  end
  object qrySelections: TFDQuery
    Connection = dmProductionSelectionsReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT PO.ID'
      #9',PO.ProjectID'
      #9',PO.BuilderOptionsID'
      #9',AC.GeneralCategoryID'
      #9',AC.MainCategoryID'
      '--'#9',MC.Description AS MainCategory'
      
        #9',FORMAT(MC.MainSort,'#39'00'#39') + '#39' - '#39'+ MC.Description AS MainCatego' +
        'ry'
      #9',AC.SubCategoryID AS OptionsSubCategoryID'
      #9',SC.Description AS SubCategory'
      #9',PO.BuilderSubCategoryID'
      
        #9',CASE WHEN PO.ID IS NULL THEN '#39'None*'#39' ELSE PO.OptionCode END AS' +
        ' OptionCode'
      #9',PO.Description'
      #9',PO.InActiveDate'
      #9',PO.HasQty'
      #9',PO.HasLocation'
      
        #9',CAST(CASE WHEN LEN(MC.ChoiceType) = 0 THEN 0 ELSE 1 END AS BIT' +
        ')AS HasChoices'
      #9',LO.LocationID'
      #9',L.Description AS Location'
      #9',MC.ChoiceType'
      #9',FC1.WoodTypeID'
      #9',FC1.FinishID AS WoodFinishID'
      #9',WT.Description + '#39' - '#39'+ CF.Description AS WoodFinish'
      #9',FC2.DoorStyleID'
      #9',DS.Description AS DoorStyle'
      #9',HC1.StyleID'
      #9',HC1.SizeID'
      #9',HC1.CenterID'
      
        #9',HS.Description+'#39' - '#39'+HZ.Description+'#39' - '#39'+HCT.Description AS S' +
        'tyleSizeCenter'
      #9',HC2.FinishID AS HardwareFinishID'
      #9',HF.Description AS HardwareFinish'
      #9',PO.SortOrder'
      #9',PO.Disabled'
      #9',PO.LoggedBy'
      #9',PO.LoggedDate'
      
        #9',CAST(CASE WHEN LO.JobID IS NULL THEN 0 ELSE 1 END AS BIT) AS S' +
        'elected'
      #9',LO.JobID'
      #9',LO.Qty'
      #9',LO.Price'
      ' '#9',ROW_NUMBER() OVER(ORDER BY PO.ID) AS RowID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Lot_Num'
      #9',C.Name AS Builder'
      #9',P.ProjectName'
      #9',P.OptionsProgramID'
      #9',BP.Description AS BuilderProgramName'
      #9',PLN.[Plan]'
      #9',PD.PCOID'
      #9',PCO.PCONumber'
      #9',CASE '
      
        #9#9'WHEN FC1.ID IS NOT NULL THEN WT.Description + '#39' - '#39'+ CF.Descri' +
        'ption '
      
        #9#9'WHEN HC1.ID IS NOT NULL THEN HS.Description+'#39' - '#39'+HZ.Descripti' +
        'on+'#39' - '#39'+HCT.Description'
      #9#9'ELSE NULL'
      #9#9'END AS Choice1'
      #9',CASE '
      #9#9'WHEN FC2.ID IS NOT NULL THEN DS.Description '
      #9#9'WHEN HC2.ID IS NOT NULL THEN HF.Description'
      #9#9'ELSE NULL'
      #9#9'END AS Choice2'
      #9',L.Description AS Location'
      #9',V.FinalVersionDate'
      #9',V.FinalVersionBy'
      #9',ISNULL(A.Description,CF.Application) AS [Application]'
      #9',ISNULL(G.Description,CG.Description) AS [Group]'
      #9',HZ.SmallLarge'
      
        #9',CASE WHEN ISNULL(LO.Qty,0) = 0 THEN 1 ELSE LO.Qty END * LO.Pri' +
        'ce AS CalcExtPrice'
      ' '#9',O.OptionCode AS CompanyOptionCode'
      #9',O.Description AS CompanyOptionDescription'
      #9',BSC.Description AS BuilderSubCategory'
      ' '#9',GC.Description AS GeneralCategory'
      #9',LO.ProjectOptionsPricingProgramID'
      
        #9',(SELECT COUNT(*) FROM CompanyOptions.dbo.Options WHERE Categor' +
        'iesID = AC.ID) AS NoOfoptions'
      #9',O.OptionCode'
      #9',O.ID'
      #9',P.ManagedSelfManaged'
      ' '#9',SH.Description AS SpecHome'
      ' '#9',JD.pd_pctDES AS PCTDesigner'
      #9',WT.Description AS WoodType'
      #9',OP.Terminology'
      #9',JD.Elevation'
      #9',PD.GarageLocation'
      #9',PD.BuildingNumber'
      #9',JD.pd_Release'
      #9',JD.pd_BuildSequence'
      #9',SKU.SKU'
      #9',PR1.PartNumber AS PartNumber1'
      #9',PR2.PartNumber AS PartNumber2'
      'FROM CompanyOptions.dbo.LotOptions LO '
      
        #9'INNER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.JobID' +
        ' = LO.JobID AND V.ID = LO.VersionID '
      #9'INNER JOIN mpcs.dbo.PCProductionData PD ON PD.JobID = LO.JobID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Lot_Num, ContractorID, Pro' +
        'jectID, SpecHomeID, pd_pctDES, Elevation, pd_Release, pd_BuildSe' +
        'quence FROM mpcs.dbo.PCJobData) JD ON JD.ID = LO.JobID'
      #9'INNER JOIN mpcs.dbo.ProductProjects P ON P.ID = JD.ProjectID'
      
        #9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = LO.P' +
        'rojectOptionsID'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON A' +
        'C.ID = O.CategoriesID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionMainCategories MC ON M' +
        'C.ID = AC.MainCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionGeneralCategories GC O' +
        'N GC.ID = AC.GeneralCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC' +
        '.ID = AC.SubCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsProjectPricing PP ON ' +
        'PP.ProjectID = PO.ProjectID '
      #9#9'AND PP.ProjectOptionsID = LO.ProjectOptionsID '
      #9#9'AND PP.PlanID = LO.PlanID '
      
        #9#9'AND PP.ProjectOptionsPricingProgramID = LO.ProjectOptionsPrici' +
        'ngProgramID'
      ''
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotFinishChoices1 FC1 ON FC1' +
        '.JobID = LO.JobID AND FC1.ProjectOptionsID = PO.ID AND FC1.Versi' +
        'onID = V.ID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotFinishChoices2 FC2 ON FC2' +
        '.JobID = LO.JobID AND FC2.ProjectOptionsID = PO.ID AND FC2.Versi' +
        'onID = V.ID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceFinishes CF ON CF.ID = FC1.Finis' +
        'hID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = FC1.Wood' +
        'TypeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceDoorStyles DS ON DS.ID = FC2.Doo' +
        'rStyleID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotHardwareChoices1 HC1 ON H' +
        'C1.JobID = LO.JobID AND HC1.ProjectOptionsID = PO.ID AND HC1.Ver' +
        'sionID = V.ID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotHardwareChoices2 HC2 ON H' +
        'C2.JobID = LO.JobID AND HC2.ProjectOptionsID = PO.ID AND HC2.Ver' +
        'sionID = V.ID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyles HS ON HS.ID = HC1' +
        '.StyleID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSizes HZ ON HZ.ID = HC1.' +
        'SizeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareCenters HCT ON HCT.ID = ' +
        'HC1.CenterID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishes HF ON HF.ID = H' +
        'C2.FinishID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareApplications A ON A.ID =' +
        ' HS.HardwareApplicationID '
      '  '
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishesGroup G ON G.ID ' +
        '= HF.GroupID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceFinishesGroup CG ON CG.ID = CF.G' +
        'roupID'
      ''
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionLocations L ON L.ID = ' +
        'LO.LocationID'
      ''
      #9'LEFT OUTER JOIN mpcs.dbo.Contractor C ON C.ID = P.BuilderID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.ID =' +
        ' P.OptionsProgramID'
      #9'LEFT OUTER JOIN mpcs.dbo.ProjectPlans PLN ON PLN.ID = LO.PlanID'
      #9'LEFT OUTER JOIN mpcs.dbo.PCOs PCO ON PCO.ID = PD.PCOID'
      #9
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderSubCategories BSC ON ' +
        'BSC.ID = PO.BuilderSubCategoryID'
      ' '#9'LEFT OUTER JOIN SpecHome SH ON SH.ID = JD.SpecHomeID'
      ''
      
        #9'LEFT OUTER JOIN mpcs.dbo.OptionsPricing OP ON OP.OPID = DS.Opti' +
        'onsPricingID'
      #9
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC ON S' +
        'SC.StyleID = HC1.StyleID AND SSC.SizeID = HC1.SizeID AND SSC.Cen' +
        'terID = HC1.CenterID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSKUs SKU ON SKU.Hardware' +
        'ChoiceID = SSC.ID AND SKU.HardwareFinishID = HC2.FinishID'
      
        #9'LEFT OUTER JOIN Hardware.dbo.SKUs PR1 ON PR1.ID = SKU.HardwareI' +
        'D1 '
      
        #9'LEFT OUTER JOIN Hardware.dbo.SKUs PR2 ON PR2.ID = SKU.HardwareI' +
        'D2'
      ''
      
        '--'#9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.PCOID = PD.PC' +
        'OID'
      
        '--'#9'LEFT OUTER JOIN ProjectPlansContractAddendum PPA ON PPA.Proje' +
        'ctID = JD.ProjectID AND PPA.PlanID = PD.PlanID AND PPA.Addendum ' +
        '= SH.ContractAddendum'
      'WHERE PD.AllSelectionsCompleteDate IS NOT NULL'
      
        #9'AND CAST(V.FinalVersionDate AS DATE) BETWEEN CAST(@STARTDATE AS' +
        ' DATE) AND CAST(@ENDDATE AS DATE)')
    Left = 152
    Top = 208
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45658d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46022d
      end>
  end
  object dsSelections: TDataSource
    DataSet = qrySelections
    Left = 184
    Top = 208
  end
  object pmPeriod: TPopupMenu
    Left = 170
    Top = 341
    object GroupThisColumnByDay1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = GroupThisColumnByDay1Click
    end
    object GroupThisColumnByWeek1: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = GroupThisColumnByWeek1Click
    end
    object GroupThisColumnByMonth1: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = GroupThisColumnByMonth1Click
    end
    object GroupByQuarter1: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = GroupByQuarter1Click
    end
    object GroupThisColumnByYear1: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = GroupThisColumnByYear1Click
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 22347976
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object SaveDialog1: TSaveDialog
    Left = 336
    Top = 264
  end
end
