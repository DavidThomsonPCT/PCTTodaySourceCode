object frmPlanPCOStatus: TfrmPlanPCOStatus
  Left = 0
  Top = 0
  Caption = 'Plan PCO Status'
  ClientHeight = 730
  ClientWidth = 1266
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1266
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 297
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPCOs.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnRefresh: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Data'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdStatus
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdStatus
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdStatus
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdStatus
      end
      object ToolButton1: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object grdStatus: TcxGrid
    Left = 0
    Top = 41
    Width = 1266
    Height = 689
    Align = alClient
    TabOrder = 1
    object tvStatus: TcxGridDBTableView
      OnCellClick = tvStatusCellClick
      OnCellDblClick = tvStatusCellDblClick
      OnEditing = tvStatusEditing
      DataController.DataSource = dsStatus
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'RowID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvStatusPlan
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.HideFocusRectOnExit = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPCOs.styOddRow
      object tvStatusRowID: TcxGridDBColumn
        DataBinding.FieldName = 'RowID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvStatusPCOID: TcxGridDBColumn
        DataBinding.FieldName = 'PCOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusProjectID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvStatusPlanID: TcxGridDBColumn
        DataBinding.FieldName = 'PlanID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvStatusPCOStatusID: TcxGridDBColumn
        Caption = 'PCO Status ID'
        DataBinding.FieldName = 'PCOStatusID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvStatusPCOStatus: TcxGridDBColumn
        Caption = 'Plan Overall Status'
        DataBinding.FieldName = 'PCOStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
        Width = 110
      end
      object tvStatusApprovedDrawings: TcxGridDBColumn
        Caption = 'Base House Drawings'
        DataBinding.FieldName = 'ApprovedDrawings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
        Width = 110
      end
      object tvStatusContractAddendum: TcxGridDBColumn
        Caption = 'Base House Contract'
        DataBinding.FieldName = 'ContractAddendum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
        Width = 110
      end
      object tvStatusOptionsPricing: TcxGridDBColumn
        Caption = 'Options Pricing'
        DataBinding.FieldName = 'OptionsPricing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
        Width = 110
      end
      object tvStatusMerchandisingDrawings: TcxGridDBColumn
        Caption = 'Merchandising Drawings'
        DataBinding.FieldName = 'MerchandisingDrawings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusMerchandisingDrawingsStylesGetContentStyle
        Width = 110
      end
      object tvStatusBuyerOptions: TcxGridDBColumn
        Caption = 'Buyer Options Catalog'
        DataBinding.FieldName = 'BuyerOptions'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
        Width = 110
      end
      object tvStatusAPCSpecifications: TcxGridDBColumn
        Caption = 'APC Specifications'
        DataBinding.FieldName = 'APCSpecifications'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
        Width = 110
      end
      object tvStatusMasterContract: TcxGridDBColumn
        Caption = 'Master Contract'
        DataBinding.FieldName = 'MasterContract'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
        Width = 110
      end
      object tvStatusMasterCabinetFiles: TcxGridDBColumn
        Caption = 'Master Cabinet File'
        DataBinding.FieldName = 'MasterCabinetFiles'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
        Width = 110
      end
      object tvStatusFieldMeasureBooks: TcxGridDBColumn
        Caption = 'Field Measure Books'
        DataBinding.FieldName = 'FieldMeasureBooks'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
        Width = 110
      end
      object tvStatusContractAddendumID: TcxGridDBColumn
        Caption = 'Base House Contract ID'
        DataBinding.FieldName = 'ContractAddendumID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlanContractAddendumID: TcxGridDBColumn
        Caption = 'Plan Base House Contract ID'
        DataBinding.FieldName = 'PlanContractAddendumID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusApprovedDrawingsID: TcxGridDBColumn
        Caption = 'Base House Drawings ID'
        DataBinding.FieldName = 'ApprovedDrawingsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusMerchandisingDrawingsID: TcxGridDBColumn
        Caption = 'Merchandising Drawings ID'
        DataBinding.FieldName = 'MerchandisingDrawingsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlanApprovedDrawingsID: TcxGridDBColumn
        Caption = 'Plan Approved Drawings ID'
        DataBinding.FieldName = 'PlanApprovedDrawingsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlanMerchandisingDrawingsID: TcxGridDBColumn
        Caption = 'Plan Merchandising Drawings ID'
        DataBinding.FieldName = 'PlanMerchandisingDrawingsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusAPCSpecificationsID: TcxGridDBColumn
        Caption = 'APC Specifications ID'
        DataBinding.FieldName = 'APCSpecificationsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlanAPCSpecificationsID: TcxGridDBColumn
        Caption = 'Plan APC Specifications ID'
        DataBinding.FieldName = 'PlanAPCSpecificationsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusOptionsPricingID: TcxGridDBColumn
        Caption = 'Options Pricing ID'
        DataBinding.FieldName = 'OptionsPricingID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlanOptionsPricingID: TcxGridDBColumn
        Caption = 'Plan Options Pricing ID'
        DataBinding.FieldName = 'PlanOptionsPricingID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusBuyerOptionsProgramID: TcxGridDBColumn
        Caption = 'Buyer Options Catalog ID'
        DataBinding.FieldName = 'BuyerOptionsProgramID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlanBuyerOptionsProgramID: TcxGridDBColumn
        Caption = 'Plan Buyer Options Catalog ID'
        DataBinding.FieldName = 'PlanBuyerOptionsProgramID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusMasterCabinetFileID: TcxGridDBColumn
        Caption = 'Master Cabinet File ID'
        DataBinding.FieldName = 'MasterCabinetFileID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlanMasterCabinetFileID: TcxGridDBColumn
        Caption = 'Plan Master Cabinet File ID'
        DataBinding.FieldName = 'PlanMasterCabinetFileID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusMasterContractID: TcxGridDBColumn
        Caption = 'Master Contract ID'
        DataBinding.FieldName = 'MasterContractID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlanMasterContractID: TcxGridDBColumn
        Caption = 'Plan Master Contract ID'
        DataBinding.FieldName = 'PlanMasterContractID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusFieldMeasureBooksID: TcxGridDBColumn
        Caption = 'Field Measure Books ID'
        DataBinding.FieldName = 'FieldMeasureBooksID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvStatusPlanFieldMeasureBooksID: TcxGridDBColumn
        Caption = 'Plan Field Measure Books ID'
        DataBinding.FieldName = 'PlanFieldMeasureBooksID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvStatus: TcxGridLevel
      GridView = tvStatus
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 536
    Top = 120
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdStatus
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
        'Plan PCO Status')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object datStatus: TFDQuery
    CachedUpdates = True
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ROW_NUMBER() OVER(ORDER BY (SELECT 100)) AS RowID'
      #9',PCO.ID AS PCOID'
      #9',PCO.PCONumber'
      #9',PCO.ProjectID'
      #9',P.ProjectName'
      #9',PP.ID AS PlanID'
      #9',PP.[Plan]'
      #9',S.PCOStatusID'
      #9',SD.Description AS PCOStatus'
      #9',CA.ContractAddendumID'
      #9',CA.PlanContractAddendumID'
      #9',CA.PCOStatus AS ContractAddendum'
      #9',AD.ApprovedDrawingsID'
      #9',AD.PlanApprovedDrawingsID'
      #9',AD.PCOStatus AS ApprovedDrawings'
      #9',MR.MerchandisingDrawingsID'
      #9',MR.PlanMerchandisingDrawingsID'
      #9',MR.PCOStatus AS MerchandisingDrawings'
      #9',APC.APCSpecificationsID'
      #9',APC.PlanAPCSpecificationsID'
      #9',APC.PCOStatus AS APCSpecifications'
      #9',OP.OptionsPricingID'
      #9',OP.PlanOptionsPricingID'
      #9',OP.PCOStatus AS OptionsPricing'
      #9',BO.BuyerOptionsProgramID'
      #9',BO.PlanBuyerOptionsProgramID'
      #9',BO.PCOStatus AS BuyerOptions'
      #9',MC.MasterCabinetFileID'
      #9',MC.PlanMasterCabinetFileID'
      #9',MC.PCOStatus AS MasterCabinetFiles'
      #9',CT.MasterContractID'
      #9',CT.PlanMasterContractID'
      #9',CT.PCOStatus AS MasterContract'
      #9',FM.FieldMeasureBooksID'
      #9',FM.PlanFieldMeasureBooksID'
      #9',FM.PCOStatus AS FieldMeasureBooks'
      'FROM PCOProjectStakeHolders SH '
      
        #9'INNER JOIN PCOs PCO ON PCO.ID = SH.PCOID AND PCO.ProjectID = SH' +
        '.ProjectID'
      #9'INNER JOIN ProductProjects P ON P.ID = PCO.ProjectID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = PCO.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlanOverallStatus S ON S.ProjectID = SH.' +
        'ProjectID AND S.PCOID = SH.PCOID AND S.PlanID = PP.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus SD ON SD.ID = S.PCOStatusID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanContractAddendumID, P.Contr' +
        'actAddendumID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descripti' +
        'on AS PCOStatus FROM ProjectPlansContractAddendum P LEFT OUTER J' +
        'OIN PCOProjectStatus S ON S.ID = P.PCOStatusID) CA ON CA.Contrac' +
        'tAddendumID = SH.ContractAddendumID AND CA.ProjectID = PCO.Proje' +
        'ctID AND CA.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanApprovedDrawingsID, P.Appro' +
        'vedDrawingsID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descripti' +
        'on AS PCOStatus FROM ProjectPlansApprovedDrawings P LEFT OUTER J' +
        'OIN PCOProjectStatus S ON S.ID = P.PCOStatusID) AD ON AD.Approve' +
        'dDrawingsID = SH.ApprovedDrawingsID AND AD.ProjectID = PCO.Proje' +
        'ctID AND AD.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanMerchandisingDrawingsID, P.' +
        'MerchandisingDrawingsID, P.PlanID, P.PCOStatusID, P.ProjectID, S' +
        '.Description AS PCOStatus FROM ProjectPlansMerchandisingDrawings' +
        ' P LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) M' +
        'R ON MR.MerchandisingDrawingsID = SH.MerchandisingDrawingsID AND' +
        ' MR.ProjectID = PCO.ProjectID AND MR.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanAPCSpecificationsID,P.APCSp' +
        'ecificationsID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descript' +
        'ion AS PCOStatus FROM ProjectPlansAPCSpecifications P LEFT OUTER' +
        ' JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) APC ON APC.APC' +
        'SpecificationsID = SH.APCSpecificationsID AND APC.ProjectID = PC' +
        'O.ProjectID AND APC.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanOptionsPricingID, P.Options' +
        'PricingID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Description A' +
        'S PCOStatus FROM ProjectPlansOptionsPricingProgram P LEFT OUTER ' +
        'JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) OP ON OP.Option' +
        'sPricingID = SH.OptionsPricingID AND OP.ProjectID = PCO.ProjectI' +
        'D AND OP.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanBuyerOptionsProgramID, P.Bu' +
        'yerOptionsProgramID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Des' +
        'cription AS PCOStatus FROM ProjectPlansBuyerOptionsProgram P LEF' +
        'T OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) BO ON B' +
        'O.BuyerOptionsProgramID = SH.BuyerOptionsProgramID AND BO.Projec' +
        'tID = PCO.ProjectID AND BO.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanMasterCabinetFileID, P.Mast' +
        'erCabinetFileID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descrip' +
        'tion AS PCOStatus FROM ProjectPlansMasterCabinetFile P LEFT OUTE' +
        'R JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) MC ON MC.Mast' +
        'erCabinetFileID = SH.MasterCabinetFileID AND MC.ProjectID = PCO.' +
        'ProjectID AND MC.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanMasterContractID, P.MasterC' +
        'ontractID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Description A' +
        'S PCOStatus FROM ProjectPlansMasterContract P LEFT OUTER JOIN PC' +
        'OProjectStatus S ON S.ID = P.PCOStatusID) CT ON CT.MasterContrac' +
        'tID = SH.MasterContractID AND CT.ProjectID = PCO.ProjectID AND C' +
        'T.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanFieldMeasureBooksID,P.Field' +
        'MeasureBooksID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descript' +
        'ion AS PCOStatus FROM ProjectPlansFieldMeasureBooks P LEFT OUTER' +
        ' JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) FM ON FM.Field' +
        'MeasureBooksID = SH.FieldMeasureBooksID AND FM.ProjectID = PCO.P' +
        'rojectID AND FM.PlanID = PP.ID'
      ''
      '')
    Left = 160
    Top = 152
  end
  object dsStatus: TDataSource
    DataSet = datStatus
    Left = 160
    Top = 208
  end
  object MainMenu1: TMainMenu
    Left = 64
    Top = 160
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Modules2: TMenuItem
        Caption = 'Status'
        OnClick = Modules2Click
      end
    end
  end
  object qryPCOStatus: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM PCOProjectStatus')
    Left = 264
    Top = 216
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 120
    Top = 360
    PixelsPerInch = 96
    object styPCOStatus: TcxStyle
    end
  end
end
