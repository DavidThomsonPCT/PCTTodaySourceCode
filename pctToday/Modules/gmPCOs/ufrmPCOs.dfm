inherited frmPCOs: TfrmPCOs
  Left = 2104
  Top = 53
  Caption = 'All PCOs'
  ClientHeight = 719
  ClientWidth = 1658
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitLeft = -548
  ExplicitWidth = 1676
  ExplicitHeight = 780
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 700
    Width = 1658
    ExplicitTop = 700
    ExplicitWidth = 1658
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1658
    Height = 41
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 448
      Top = 12
      Width = 41
      Height = 13
      Caption = 'GridView'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 392
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPCOs.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPCOs
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPCOs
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
        GridLink = grdPCOs
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPCOs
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
    object cbGridView: TcxComboBox
      Left = 495
      Top = 9
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Status'
        'Versions')
      Properties.OnChange = cbGridViewPropertiesChange
      TabOrder = 1
      Text = 'Status'
      Width = 121
    end
    object btnPlanPCOStatus: TcxButton
      Left = 704
      Top = 9
      Width = 129
      Height = 25
      Caption = 'Plan Category Status'
      TabOrder = 2
      OnClick = btnPlanPCOStatusClick
    end
  end
  object grdPCOs: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1658
    Height = 659
    Align = alClient
    TabOrder = 2
    object btvPCOS: TcxGridDBBandedTableView
      OnCellDblClick = btvPCOSCellDblClick
      OnEditing = btvPCOSEditing
      DataController.DataSource = dsPCOVersions
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PCOID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = btvPCOSBuilderName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = btvPCOSBuilderName
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = btvPCOSCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'PCO'
          Width = 562
        end
        item
          Caption = 'Building & Merchandising'
          Width = 537
        end
        item
          Caption = 'Order Processing'
          Width = 175
        end
        item
          Caption = 'Master Cabinet Files'
          Width = 175
        end
        item
          Caption = 'Field Measure & Scheduling'
          Width = 175
        end>
      object btvPCOSProjectID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvPCOSPCOID: TcxGridDBBandedColumn
        Caption = 'PCO ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvPCOSProjectName: TcxGridDBBandedColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 103
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvPCOSBuilderName: TcxGridDBBandedColumn
        Caption = 'Builder Name'
        DataBinding.FieldName = 'BuilderName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 103
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvPCOSPCONumber: TcxGridDBBandedColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 37
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvPCOSRequestDate: TcxGridDBBandedColumn
        Caption = 'Request Date'
        DataBinding.FieldName = 'RequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 69
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvPCOSRequestCompleteDate: TcxGridDBBandedColumn
        Caption = 'Request Complete Date'
        DataBinding.FieldName = 'RequestCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 90
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object btvPCOSDescription: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 159
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object btvPCOSCompleteDate: TcxGridDBBandedColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object btvPCOSContractAddendum: TcxGridDBBandedColumn
        Caption = 'Base House Contract'
        DataBinding.FieldName = 'ContractAddendum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 96
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvPCOSApprovedDrawings: TcxGridDBBandedColumn
        Caption = 'Approved Drawings'
        DataBinding.FieldName = 'ApprovedDrawings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 96
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvPCOSAPCSpecifications: TcxGridDBBandedColumn
        Caption = 'APC Specifications'
        DataBinding.FieldName = 'APCSpecifications'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 96
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvPCOSOptionsPricing: TcxGridDBBandedColumn
        Caption = 'Options Pricing'
        DataBinding.FieldName = 'OptionsPricing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 96
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvPCOSBuyerOptionsProgram: TcxGridDBBandedColumn
        Caption = 'Buyer Options Catalog'
        DataBinding.FieldName = 'BuyerOptionsProgram'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvPCOSMasterCabinetFile: TcxGridDBBandedColumn
        Caption = 'Master Cabinet File'
        DataBinding.FieldName = 'MasterCabinetFile'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvPCOSMasterContract: TcxGridDBBandedColumn
        Caption = 'Master Contract'
        DataBinding.FieldName = 'MasterContract'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvPCOSFieldMeasureBooks: TcxGridDBBandedColumn
        Caption = 'Field Measure Books'
        DataBinding.FieldName = 'FieldMeasureBooks'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
    end
    object lvPCOs: TcxGridLevel
      GridView = btvPCOS
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 866
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 903
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 830
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 939
    Top = 4
  end
  object dsPCOVersions: TDataSource
    DataSet = qryPCOStatus
    Left = 280
    Top = 216
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 1008
    Top = 5
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 976
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
      ReportDocument.CreationDate = 45576.600965729170000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 112
    Top = 316
  end
  object qryPCOVersions: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' P.ID'
      #9',H.PCOID'
      #9',PP.ID AS ProjectID'
      #9',PP.ProjectName'
      #9',C.[Name] AS BuilderName'
      #9',P.PCONumber'
      #9',P.RequestDate'
      #9',P.RequestCompleteDate'
      #9',P.[Description]'
      #9',P.CompleteDate'
      #9',CA.Addendum AS ContractAddendum'
      #9',AD.[Version] AS ApprovedDrawings'
      #9',CS.Revision AS APCSpecifications'
      #9',OP.Version AS OptionsPricing'
      #9',BO.Revision AS BuyerOptionsProgram'
      #9',CF.[Version] AS MasterCabinetFile'
      #9',MC.Revision AS MasterContract'
      #9',FM.Revision AS FieldMeasureBooks'
      'FROM PCOs P'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = P.ProjectID'
      #9'LEFT OUTER JOIN PCOProjectStakeHolders H ON P.ID = H.PCOID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      
        #9'LEFT OUTER JOIN ProjectContractAddendum CA ON CA.ID = H.Contrac' +
        'tAddendumID'
      
        #9'LEFT OUTER JOIN ProjectApprovedDrawings AD ON AD.ID = H.Approve' +
        'dDrawingsID'
      
        #9'LEFT OUTER JOIN ProjectAPCSpecifications CS ON CS.ID = H.APCSpe' +
        'cificationsID'
      
        #9'LEFT OUTER JOIN ProjectOptionsPricingProgram OP ON OP.ID = H.Op' +
        'tionsPricingID'
      
        #9'LEFT OUTER JOIN ProjectBuyerOptionsProgram BO ON BO.ID = H.Buye' +
        'rOptionsProgramID'
      
        #9'LEFT OUTER JOIN ProjectMasterCabinetFile CF ON CF.ID = H.Master' +
        'CabinetFileID'
      
        #9'LEFT OUTER JOIN ProjectMasterContract MC ON MC.ID = H.MasterCon' +
        'tractID'
      
        #9'LEFT OUTER JOIN ProjectFieldMeasureBooks FM ON FM.ID = H.FieldM' +
        'easureBooksID'
      'WHERE PP.Status = '#39'Active'#39
      '')
    Left = 264
    Top = 160
  end
  object MainMenu1: TMainMenu
    Left = 120
    Top = 200
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Categories1: TMenuItem
        Caption = 'Categories'
        OnClick = Categories1Click
      end
      object TaskItems1: TMenuItem
        Caption = 'Task/Items'
        OnClick = TaskItems1Click
      end
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdPCOs
    PopupMenus = <>
    Left = 114
    Top = 260
  end
  object qryPCOStatus: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' P.ID'
      #9',H.PCOID'
      #9',PP.ID AS ProjectID'
      #9',PP.ProjectName'
      #9',C.[Name] AS BuilderName'
      #9',P.PCONumber'
      #9',P.RequestDate'
      #9',P.RequestCompleteDate'
      #9',P.[Description]'
      #9',P.CompleteDate'
      #9',CA.PCOStatus AS ContractAddendum'
      #9',AD.PCOStatus AS ApprovedDrawings'
      #9',CS.PCOStatus AS APCSpecifications'
      #9',OP.PCOStatus AS OptionsPricing'
      #9',BO.PCOStatus AS BuyerOptionsProgram'
      #9',CF.PCOStatus AS MasterCabinetFile'
      #9',MC.PCOStatus AS MasterContract'
      #9',FM.PCOStatus AS FieldMeasureBooks'
      'FROM PCOs P'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = P.ProjectID'
      #9'LEFT OUTER JOIN PCOProjectStakeHolders H ON P.ID = H.PCOID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS PCOStatus FROM P' +
        'rojectContractAddendum P LEFT OUTER JOIN PCOProjectStatus S ON S' +
        '.ID = P.PCOStatusID)  CA ON CA.ID = H.ContractAddendumID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS PCOStatus FROM P' +
        'rojectApprovedDrawings P LEFT OUTER JOIN PCOProjectStatus S ON S' +
        '.ID = P.PCOStatusID) AD ON AD.ID = H.ApprovedDrawingsID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS PCOStatus FROM P' +
        'rojectAPCSpecifications P LEFT OUTER JOIN PCOProjectStatus S ON ' +
        'S.ID = P.PCOStatusID) CS ON CS.ID = H.APCSpecificationsID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS PCOStatus FROM P' +
        'rojectOptionsPricingProgram P LEFT OUTER JOIN PCOProjectStatus S' +
        ' ON S.ID = P.PCOStatusID) OP ON OP.ID = H.OptionsPricingID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS PCOStatus FROM P' +
        'rojectBuyerOptionsProgram P LEFT OUTER JOIN PCOProjectStatus S O' +
        'N S.ID = P.PCOStatusID) BO ON BO.ID = H.BuyerOptionsProgramID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS PCOStatus FROM P' +
        'rojectMasterCabinetFile P LEFT OUTER JOIN PCOProjectStatus S ON ' +
        'S.ID = P.PCOStatusID) CF ON CF.ID = H.MasterCabinetFileID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS PCOStatus FROM P' +
        'rojectMasterContract P LEFT OUTER JOIN PCOProjectStatus S ON S.I' +
        'D = P.PCOStatusID) MC ON MC.ID = H.MasterContractID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS PCOStatus FROM P' +
        'rojectFieldMeasureBooks P LEFT OUTER JOIN PCOProjectStatus S ON ' +
        'S.ID = P.PCOStatusID) FM ON FM.ID = H.FieldMeasureBooksID'
      '')
    Left = 296
    Top = 160
  end
end
