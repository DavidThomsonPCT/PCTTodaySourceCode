inherited frmPaymentAllocationReport: TfrmPaymentAllocationReport
  Left = 2104
  Top = 53
  Caption = 'Payment Allocation Report'
  ClientHeight = 820
  ClientWidth = 1822
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1840
  ExplicitHeight = 861
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 801
    Width = 1822
    ExplicitTop = 801
    ExplicitWidth = 1822
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 1822
    Height = 736
    Align = alClient
    TabOrder = 1
    object tvReport: TcxGridDBTableView
      OnMouseDown = tvReportMouseDown
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PaymentID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvReportAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvReportAmount
        end>
      DataController.OnCompare = tvReportDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPaymentAllocationReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportProductline: TcxGridDBColumn
        Caption = 'Product line'
        DataBinding.FieldName = 'Productline'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvReportProductlineStylesGetContentStyle
        Width = 95
      end
      object tvReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportJob_Location: TcxGridDBColumn
        Caption = 'Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportSalesRep: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'SalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvReportStageDate: TcxGridDBColumn
        Caption = 'Stage Date'
        DataBinding.FieldName = 'StageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportPaymentID: TcxGridDBColumn
        Caption = 'Payment #'
        DataBinding.FieldName = 'PaymentID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportPaymentMethod: TcxGridDBColumn
        Caption = 'Payment Method'
        DataBinding.FieldName = 'PaymentMethod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportMethodID: TcxGridDBColumn
        DataBinding.FieldName = 'MethodID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportReference: TcxGridDBColumn
        DataBinding.FieldName = 'Reference'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvReportReceivedDate: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'ReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportAmount: TcxGridDBColumn
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportApplicationID: TcxGridDBColumn
        DataBinding.FieldName = 'ApplicationID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportApplication: TcxGridDBColumn
        DataBinding.FieldName = 'Application'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvReportLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportProductLineID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1822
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
      Images = dmPaymentAllocationReport.ButtonImageList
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
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Caption = 'btnDateRange'
        Enabled = False
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 441
      Top = 12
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
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 41
    Width = 1822
    Height = 24
    Align = alTop
    TabOrder = 3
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
    ClientRectRight = 1822
    ClientRectTop = 24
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
    Connection = dmPaymentAllocationReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT P.JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',C.Name AS Contractor'
      #9',P.PaymentID'
      #9',P.ReceivedDate'#9
      #9',P.MethodID'
      #9',P.PaymentMethod'
      #9',P.Reference'
      #9',P.Amount'
      #9',P.ApplicationID'
      #9',P.Application '
      #9',P.LoggedDate'
      #9',P.LoggedBy'
      #9',P.ProductLineID'
      #9',P.Productline'
      #9',P.SalesRep'
      ' '#9',P.Comments'
      #9',P.Stage'
      #9',P.StageDate'
      'FROM '
      #9'(SELECT CPS.PaymentID'
      #9#9',JD.ID AS JobID'
      #9#9',CP.Received AS ReceivedDate'#9
      #9#9',CP.MethodID'
      #9#9',CPM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',CPS.Amount'
      #9#9',CPS.ApplicationID'
      #9#9',CPA.Application '
      #9#9',CP.LoggedDate'
      #9#9',CP.LoggedBy'
      #9#9',CPS.ProductLineID'
      #9#9','#39'Cabinets'#39' AS Productline'
      #9#9',JD.Sales_Initial AS SalesRep'
      #9#9',CPS.Comments'
      #9#9',S.CabinetJobStage AS Stage'
      #9#9',S.CabinetJobStageDate AS StageDate'
      #9'FROM CustomerPayments CPS'
      #9#9'INNER JOIN CustomerPayment CP ON CP.ID = CPS.PaymentID'
      #9#9'INNER JOIN PCJobData JD ON JD.ID = ProductID'
      #9#9'INNER JOIN CustomerPaymentMethod CPM ON CPM.ID = CP.MethodID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentApplication CPA ON CPA.ID = CPS' +
        '.ApplicationID'
      #9#9'INNER JOIN vCabinetStagewithIdx S ON S.ID = JD.ID'
      #9'WHERE CPS.ProductLineID = 1'
      #9'UNION ALL'
      #9'SELECT CPS.PaymentID'
      #9#9',JD.JobID'
      #9#9',CP.Received AS ReceivedDate'#9
      #9#9',CP.MethodID'
      #9#9',CPM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',CPS.Amount'
      #9#9',CPS.ApplicationID'
      #9#9',CPA.Application '
      #9#9',CP.LoggedDate'
      #9#9',CP.LoggedBy'
      #9#9',CPS.ProductLineID'
      #9#9','#39'Appliance'#39' AS Productline'
      #9#9',JD.SalesRep'
      #9#9',CPS.Comments'
      #9#9',S.ApplianceStage AS Stage'
      #9#9',S.ApplianceStageDate AS StageDate'
      #9'FROM CustomerPayments CPS'
      #9#9'INNER JOIN CustomerPayment CP ON CP.ID = CPS.PaymentID'
      #9#9'INNER JOIN Appliance_Jobs JD ON JD.ID = ProductID'
      #9#9'INNER JOIN CustomerPaymentMethod CPM ON CPM.ID = CP.MethodID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentApplication CPA ON CPA.ID = CPS' +
        '.ApplicationID'
      #9#9'INNER JOIN vApplianceStage S ON S.App_Job_ID = JD.App_Job_ID'
      #9'WHERE CPS.ProductLineID = 2'
      #9'UNION ALL'
      #9'SELECT CPS.PaymentID'
      #9#9',JD.JobID'
      #9#9',CP.Received AS ReceivedDate'#9
      #9#9',CP.MethodID'
      #9#9',CPM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',CPS.Amount'
      #9#9',CPS.ApplicationID'
      #9#9',CPA.Application '
      #9#9',CP.LoggedDate'
      #9#9',CP.LoggedBy'
      #9#9',CPS.ProductLineID'
      #9#9','#39'Solid Surface'#39' AS Productline'
      #9#9',JD.SalesRep'
      #9#9',CPS.Comments'
      #9#9',S.CounterTopStage AS Stage'
      #9#9',S.CounterTopStageDate AS StageDate'
      #9'FROM CustomerPayments CPS'
      #9#9'INNER JOIN CustomerPayment CP ON CP.ID = CPS.PaymentID'
      #9#9'INNER JOIN CounterTop_Jobs JD ON JD.ID = ProductID'
      #9#9'INNER JOIN CustomerPaymentMethod CPM ON CPM.ID = CP.MethodID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentApplication CPA ON CPA.ID = CPS' +
        '.ApplicationID'
      #9#9'INNER JOIN vCounterTopStage S ON S.ID = JD.ID'
      #9'WHERE CPS.ProductLineID = 3'
      #9'UNION ALL'
      #9'SELECT CPS.PaymentID'
      #9#9',JD.JobID'
      #9#9',CP.Received AS ReceivedDate'#9
      #9#9',CP.MethodID'
      #9#9',CPM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',CPS.Amount'
      #9#9',CPS.ApplicationID'
      #9#9',CPA.Application '
      #9#9',CP.LoggedDate'
      #9#9',CP.LoggedBy'
      #9#9',CPS.ProductLineID'
      #9#9','#39'Flooring'#39' AS Productline'
      #9#9',JD.SalesRep'
      #9#9',CPS.Comments'
      #9#9',S.FloorStage AS Stage'
      #9#9',S.FloorStageDate AS StageDate'
      #9'FROM CustomerPayments CPS'
      #9#9'INNER JOIN CustomerPayment CP ON CP.ID = CPS.PaymentID'
      #9#9'INNER JOIN Floor_Jobs JD ON JD.ID = ProductID'
      #9#9'INNER JOIN CustomerPaymentMethod CPM ON CPM.ID = CP.MethodID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentApplication CPA ON CPA.ID = CPS' +
        '.ApplicationID'
      #9#9'INNER JOIN vFloorStage S ON S.ID = JD.ID'
      #9'WHERE CPS.ProductLineID = 4'
      #9'UNION ALL'
      #9'SELECT CPS.PaymentID'
      #9#9',JD.JobID'
      #9#9',CP.Received AS ReceivedDate'#9
      #9#9',CP.MethodID'
      #9#9',CPM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',CPS.Amount'
      #9#9',CPS.ApplicationID'
      #9#9',CPA.Application '
      #9#9',CP.LoggedDate'
      #9#9',CP.LoggedBy'
      #9#9',CPS.ProductLineID'
      #9#9','#39'Tile'#39' AS Productline'
      #9#9',JD.SalesRep'
      #9#9',CPS.Comments'
      #9#9',S.TileStage AS Stage'
      #9#9',S.TileStageDate AS StageDate'
      #9'FROM CustomerPayments CPS'
      #9#9'INNER JOIN CustomerPayment CP ON CP.ID = CPS.PaymentID'
      #9#9'INNER JOIN Tile_Jobs JD ON JD.ID = ProductID'
      #9#9'INNER JOIN CustomerPaymentMethod CPM ON CPM.ID = CP.MethodID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentApplication CPA ON CPA.ID = CPS' +
        '.ApplicationID'
      #9#9'INNER JOIN vTileStage S ON S.ID = JD.ID'
      #9'WHERE CPS.ProductLineID = 5'
      #9'UNION ALL'
      #9'SELECT CPS.PaymentID'
      #9#9',JD.JobID'
      #9#9',CP.Received AS ReceivedDate'#9
      #9#9',CP.MethodID'
      #9#9',CPM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',CPS.Amount'
      #9#9',CPS.ApplicationID'
      #9#9',CPA.Application '
      #9#9',CP.LoggedDate'
      #9#9',CP.LoggedBy'
      #9#9',CPS.ProductLineID'
      #9#9','#39'Wood'#39' AS Productline'
      #9#9',JD.SalesRep'
      #9#9',CPS.Comments'
      #9#9',S.WoodStage AS Stage'
      #9#9',S.WoodStageDate AS StageDate'
      #9'FROM CustomerPayments CPS'
      #9#9'INNER JOIN CustomerPayment CP ON CP.ID = CPS.PaymentID'
      #9#9'INNER JOIN Wood_Jobs JD ON JD.ID = ProductID'
      #9#9'INNER JOIN CustomerPaymentMethod CPM ON CPM.ID = CP.MethodID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentApplication CPA ON CPA.ID = CPS' +
        '.ApplicationID'
      #9#9'INNER JOIN vWoodStage S ON S.ID = JD.ID'
      #9'WHERE CPS.ProductLineID = 6'
      #9'UNION ALL'
      #9'SELECT CPS.PaymentID'
      #9#9',JD.JobID'
      #9#9',CP.Received AS ReceivedDate'#9
      #9#9',CP.MethodID'
      #9#9',CPM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',CPS.Amount'
      #9#9',CPS.ApplicationID'
      #9#9',CPA.Application '
      #9#9',CP.LoggedDate'
      #9#9',CP.LoggedBy'
      #9#9',CPS.ProductLineID'
      #9#9','#39'Carpet'#39' AS Productline'
      #9#9',JD.SalesRep'
      #9#9',CPS.Comments'
      #9#9',S.CarpetStage AS Stage'
      #9#9',S.CarpetStageDate AS StageDate'
      #9'FROM CustomerPayments CPS'
      #9#9'INNER JOIN CustomerPayment CP ON CP.ID = CPS.PaymentID'
      #9#9'INNER JOIN Carpet_Jobs JD ON JD.ID = ProductID'
      #9#9'INNER JOIN CustomerPaymentMethod CPM ON CPM.ID = CP.MethodID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentApplication CPA ON CPA.ID = CPS' +
        '.ApplicationID'
      #9#9'INNER JOIN vCarpetStage S ON S.ID = JD.ID'
      #9'WHERE CPS.ProductLineID = 7'
      #9'UNION ALL'
      #9'SELECT CPS.PaymentID'
      #9#9',JD.JobID'
      #9#9',CP.Received AS ReceivedDate'#9
      #9#9',CP.MethodID'
      #9#9',CPM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',CPS.Amount'
      #9#9',CPS.ApplicationID'
      #9#9',CPA.Application '
      #9#9',CP.LoggedDate'
      #9#9',CP.LoggedBy'
      #9#9',CPS.ProductLineID'
      #9#9','#39'Window Covering'#39' AS Productline'
      #9#9',JD.SalesRep'
      #9#9',CPS.Comments'
      #9#9',S.WindowStage AS Stage'
      #9#9',S.WindowStageDate AS StageDate'
      #9'FROM CustomerPayments CPS'
      #9#9'INNER JOIN CustomerPayment CP ON CP.ID = CPS.PaymentID'
      #9#9'INNER JOIN Window_Jobs JD ON JD.ID = ProductID'
      #9#9'INNER JOIN CustomerPaymentMethod CPM ON CPM.ID = CP.MethodID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentApplication CPA ON CPA.ID = CPS' +
        '.ApplicationID'
      #9#9'INNER JOIN vWindowStage S ON S.ID = JD.ID'
      #9'WHERE CPS.ProductLineID = 8'
      #9'UNION ALL'
      #9'SELECT CPS.PaymentID'
      #9#9',JD.JobID'
      #9#9',CP.Received AS ReceivedDate'#9
      #9#9',CP.MethodID'
      #9#9',CPM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',CPS.Amount'
      #9#9',CPS.ApplicationID'
      #9#9',CPA.Application '
      #9#9',CP.LoggedDate'
      #9#9',CP.LoggedBy'
      #9#9',CPS.ProductLineID'
      #9#9','#39'Design Services'#39' AS Productline'
      #9#9',JD.SalesRep'
      #9#9',CPS.Comments'
      #9#9',S.DesignStage AS Stage'
      #9#9',S.DesignStageDate AS StageDate'
      #9'FROM CustomerPayments CPS'
      #9#9'INNER JOIN CustomerPayment CP ON CP.ID = CPS.PaymentID'
      #9#9'INNER JOIN Design_Jobs JD ON JD.ID = ProductID'
      #9#9'INNER JOIN CustomerPaymentMethod CPM ON CPM.ID = CP.MethodID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentApplication CPA ON CPA.ID = CPS' +
        '.ApplicationID'
      #9#9'INNER JOIN vDesignStage S ON S.ID = JD.ID'
      #9'WHERE CPS.ProductLineID = 9) P'
      #9'INNER JOIN PCJobData JD ON JD.ID = P.JobID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        'WHERE CAST(P.ReceivedDate AS DATE) BETWEEN CAST(@STARTDATE AS DA' +
        'TE) AND CAST(@ENDDATE AS DATE)'
      '')
    Left = 344
    Top = 304
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45839d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45869d
      end>
  end
  object pmPeriod: TPopupMenu
    Left = 360
    Top = 242
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 12583272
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 360
    Top = 377
  end
end
