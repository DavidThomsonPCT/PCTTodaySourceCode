inherited frmOptionsSelector: TfrmOptionsSelector
  Left = 2104
  Top = 53
  Caption = 'Temporary Launch Point'
  ClientHeight = 718
  ClientWidth = 1626
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1644
  ExplicitHeight = 759
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 699
    Width = 1626
    ExplicitTop = 699
    ExplicitWidth = 1626
  end
  object grdOptionsSelector: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1626
    Height = 658
    Align = alClient
    TabOrder = 1
    object tvOptionsSelector: TcxGridDBTableView
      OnDblClick = tvOptionsSelectorDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvOptionsSelectorEditing
      DataController.DataSource = ds
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Column = tvOptionsSelectorProjectID
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOptionsSelectorLotPrice
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmOptionsSelector.styOddRow
      OnCustomDrawColumnHeader = tvOptionsSelectorCustomDrawColumnHeader
      object tvOptionsSelectorProjectID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectID'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorProjectOptionsPricingProgramID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectOptionsPricingProgramID'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorPlanID: TcxGridDBColumn
        DataBinding.FieldName = 'PlanID'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorMainCategory: TcxGridDBColumn
        DataBinding.FieldName = 'MainCategory'
        DataBinding.IsNullValueType = True
        Width = 95
      end
      object tvOptionsSelectorProjectOptionsID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectOptionsID'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorOptionCode: TcxGridDBColumn
        DataBinding.FieldName = 'OptionCode'
        DataBinding.IsNullValueType = True
        Width = 75
      end
      object tvOptionsSelectorPrice: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectPrice'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorLotNum: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOptionsSelectorLotPrice: TcxGridDBColumn
        DataBinding.FieldName = 'LotPrice'
        DataBinding.IsNullValueType = True
      end
      object tvOptionsSelectorProjectName: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorBuilderID: TcxGridDBColumn
        DataBinding.FieldName = 'BuilderID'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorProgramName: TcxGridDBColumn
        DataBinding.FieldName = 'ProgramName'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorJobNum: TcxGridDBColumn
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorLocationID: TcxGridDBColumn
        DataBinding.FieldName = 'LocationID'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        DataBinding.IsNullValueType = True
        Width = 65
      end
      object tvOptionsSelectorRevisionID: TcxGridDBColumn
        Caption = 'Ver. ID'
        DataBinding.FieldName = 'VersionID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOptionsSelectorRevisionDescription: TcxGridDBColumn
        DataBinding.FieldName = 'VersionNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOptionsSelectorRevisionStatus: TcxGridDBColumn
        Caption = 'Revision Status'
        DataBinding.FieldName = 'RevisionStatus'
        DataBinding.IsNullValueType = True
        Styles.OnGetContentStyle = tvOptionsSelectorRevisionStatusStylesGetContentStyle
        Width = 65
      end
      object tvOptionsSelectorBillingContact: TcxGridDBColumn
        Caption = 'Billing Contact'
        DataBinding.FieldName = 'BillingContact'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOptionsSelectorFinalVersionDate: TcxGridDBColumn
        Caption = 'Final Rev Date'
        DataBinding.FieldName = 'FinalVersionDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOptionsSelectorOCIPRequired: TcxGridDBColumn
        Caption = 'OCIP Req.'
        DataBinding.FieldName = 'OCIPRequired'
        DataBinding.IsNullValueType = True
      end
      object tvOptionsSelectorVersion: TcxGridDBColumn
        DataBinding.FieldName = 'Version'
        DataBinding.IsNullValueType = True
        Width = 55
      end
      object tvOptionsSelectorMarkUp: TcxGridDBColumn
        DataBinding.FieldName = 'MarkUp'
        DataBinding.IsNullValueType = True
      end
      object tvOptionsSelectorpd_MeetingRequiredBox: TcxGridDBColumn
        Caption = 'Meeting Required Box'
        DataBinding.FieldName = 'pd_MeetingRequiredBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Width = 65
      end
      object tvOptionsSelectorVersionStatusID: TcxGridDBColumn
        DataBinding.FieldName = 'VersionStatusID'
        DataBinding.IsNullValueType = True
      end
    end
    object lvOptionsSelector: TcxGridLevel
      GridView = tvOptionsSelector
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1626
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
      Images = dmOptionsSelector.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptionsSelector
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptionsSelector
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
        GridLink = grdOptionsSelector
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOptionsSelector
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
    object cbRetailVersion: TCheckBox
      Left = 1488
      Top = 13
      Width = 97
      Height = 17
      Caption = 'Retail Version'
      TabOrder = 1
    end
    object Button2: TButton
      Left = 544
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Button2'
      TabOrder = 2
      OnClick = Button2Click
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
  object ds: TDataSource
    DataSet = qry
    Left = 144
    Top = 296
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
      Component = grdOptionsSelector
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
      ReportDocument.CreationDate = 45736.451609317130000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qry: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Lot_Num'
      #9',JD.ProjectID'
      #9',PP.ProjectName'
      ' '#9',PP.BuilderID'
      #9',PP.OCIPRequired'
      #9',PP.MarkUp'
      #9',C.Name AS Builder'
      #9',BP.Description AS ProgramName'
      #9',PD.PlanID'
      #9',PL.[Plan]'
      #9',LO.Price AS LotPrice'
      #9',LO.Qty'
      #9',LO.LocationID'
      #9',LO.VersionID'
      #9',V.VersionNumber AS VersionNumber'
      #9',V.Description AS Version'
      #9',V.FinalVersionDate'
      #9',V.VersionStatusID'
      #9',S.Description AS RevisionStatus'
      #9',OPP.ProjectOptionsPricingProgramID'
      #9',OPP.ProjectOptionsID'
      #9',OPP.Price AS ProjectPrice'
      #9',JD.pd_MeetingRequiredBox'
      #9',MC.Description AS MainCategory'
      #9',PO.OptionCode'
      #9',LO.ProjectOptionsID'
      'FROM mpcs.dbo.PCJobData JD'
      #9'INNER JOIN mpcs.dbo.ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'INNER JOIN mpcs.dbo.Contractor C ON C.ID = PP.BuilderID'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.BuilderID' +
        ' = PP.BuilderID AND BP.ID = PP.OptionsProgramID'
      #9'INNER JOIN mpcs.dbo.PCProductionData PD ON PD.JobID = JD.ID'
      
        #9'INNER JOIN mpcs.dbo.ProjectPlans PL ON PL.ID = PD.PlanID AND PL' +
        '.ProjectID = JD.ProjectID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotOptions LO ON LO.JobID = ' +
        'JD.ID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.' +
        'JobID = JD.ID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsProjectPricing OPP ON' +
        ' OPP.ProjectID = JD.ProjectID AND OPP.PlanID = PD.PlanID AND OPP' +
        '.ProjectOptionsID = LO.ProjectOptionsID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotVersionStatus S ON S.ID =' +
        ' V.VersionStatusID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID =' +
        ' LO.ProjectOptionsID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID =' +
        ' PO.BuilderOptionsID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.Optio' +
        'nID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON A' +
        'C.ID = O.CategoriesID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionMainCategories MC ON M' +
        'C.ID = AC.MainCategoryID'
      'WHERE JD.ProjectID IS NOT NULL')
    Left = 112
    Top = 296
  end
end
