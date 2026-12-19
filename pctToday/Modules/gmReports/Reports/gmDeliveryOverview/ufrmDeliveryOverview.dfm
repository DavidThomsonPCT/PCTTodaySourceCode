inherited frmDeliveryOverview: TfrmDeliveryOverview
  Left = 2104
  Top = 53
  Caption = 'Delivery Overview'
  ClientHeight = 816
  ClientWidth = 1291
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 797
    Width = 1291
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1291
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 1289
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmDeliveryOverview.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object bnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDelivery
      end
      object btnReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnReset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDelivery
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPreview'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPagesetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDelivery
      end
      object btnExpand: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDelivery
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExporttoExcel: TToolButton
        Left = 305
        Top = 0
        Hint = 'Export To Excel'
        Caption = 'Export to Excel'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExporttoExcelClick
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Hint = 'Change Reporting Dates'
        Caption = 'Change Dates'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
      object ToolButton6: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object lblDateRange: TcxLabel
        Left = 391
        Top = 0
        AutoSize = False
        Caption = 'Start Date: 1/1/2007 '
        ParentColor = False
        Style.Color = clBtnFace
        Style.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.LookAndFeel.Kind = lfUltraFlat
        StyleFocused.LookAndFeel.Kind = lfUltraFlat
        StyleHot.LookAndFeel.Kind = lfUltraFlat
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 0
        Height = 38
        Width = 117
        AnchorX = 450
        AnchorY = 19
      end
    end
  end
  object grdDelivery: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1291
    Height = 732
    Align = alClient
    TabOrder = 2
    LookAndFeel.NativeStyle = False
    object tvDelivery: TcxGridDBTableView
      DataController.DataSource = dsDelivery
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvDeliveryJobNum
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvDeliveryDeposit_Amount
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvDeliveryDesign_Deposit_Amount
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvDeliveryFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvDeliveryJobNum
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvDeliveryDeposit_Amount
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvDeliveryDesign_Deposit_Amount
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvDeliveryFinalized_Sales_Amount
        end>
      DataController.OnCompare = tvDeliveryDataControllerCompare
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmDeliveryOverview.styOddRow
      OnCustomDrawColumnHeader = tvDeliveryCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvDeliveryCustomDrawGroupCell
      object tvDeliveryJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 51
      end
      object tvDeliveryJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 54
      end
      object tvDeliveryPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 53
      end
      object tvDeliveryProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryProductLineStylesGetContentStyle
        Width = 75
      end
      object tvDeliveryContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDeliveryJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvDeliveryJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvDeliverySales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 38
      end
      object tvDeliveryShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 72
      end
      object tvDeliveryFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryDesign_Deposit_Received: TcxGridDBColumn
        Caption = 'Design Deposit Received'
        DataBinding.FieldName = 'Design_Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryDesign_Deposit_Amount: TcxGridDBColumn
        Caption = 'Design Deposit Amount'
        DataBinding.FieldName = 'Design_Deposit_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryDeposit_Amount: TcxGridDBColumn
        Caption = 'Deposit Amount'
        DataBinding.FieldName = 'Deposit_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryPreLien_Sent: TcxGridDBColumn
        Caption = 'PreLien Sent'
        DataBinding.FieldName = 'PreLien_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryPreBill_Sent: TcxGridDBColumn
        Caption = 'PreBill Sent'
        DataBinding.FieldName = 'PreBill_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryFinal_Invoice: TcxGridDBColumn
        Caption = 'Final Invoice'
        DataBinding.FieldName = 'Final_Invoice'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryClosed_by_Payment: TcxGridDBColumn
        Caption = 'Closed by Payment'
        DataBinding.FieldName = 'Closed_by_Payment'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryDelivery_Comments: TcxGridDBColumn
        Caption = 'Delivery Comments'
        DataBinding.FieldName = 'Delivery_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvDeliveryComments: TcxGridDBColumn
        Caption = 'Accounting FollowUp Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvDeliveryFollowUpDate: TcxGridDBColumn
        Caption = 'Accounting Follow Up Date'
        DataBinding.FieldName = 'FollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
    end
    object lvDelivery: TcxGridLevel
      GridView = tvDelivery
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 41
    Width = 1291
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
    ClientRectRight = 1291
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 142
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object qryDelivery: TADODataSet
    Connection = dmDeliveryOverview.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'AC.* '#13#10#9',NF.Comments'#13#10#9',NF.FollowUpDate'#13#10'FROM '#13#10'('#13#10#9'SE' +
      'LECT '#13#10#9#9' JD.ID AS JobID'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9','#39'Cabinets' +
      #39' AS ProductLine'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_Name'#13#10#9#9',JD.Job_Lo' +
      'cation'#13#10#9#9',JD.Sales_Initial'#13#10#9#9',JD.Shipped'#13#10#9#9',JD.Finalized_Sale' +
      's'#13#10#9#9',JD.Finalized_Sales_Amount'#13#10#9#9',JD.Design_Deposit_Received'#13#10 +
      #9#9',JD.Design_Deposit_Amount'#13#10#9#9',JD.Deposit_Invoiced'#13#10#9#9',JD.Depos' +
      'it_Received'#13#10#9#9',JD.Deposit_Amount'#13#10#9#9',JD.PreLien_Sent'#13#10#9#9',JD.Pre' +
      'Bill_Sent'#13#10#9#9',JD.Final_Invoice'#13#10#9#9',JD.Closed_by_Payment'#13#10#9#9',JD.D' +
      'elivery_Comments'#13#10#9'FROM PCJobData JD'#13#10#9#9'INNER JOIN customteamlog' +
      ' CTL ON CTL.JobNum = JD.ID'#13#10#9'WHERE (JD.Shipped IS NOT NULL) '#13#10#13#10 +
      #9'UNION All'#13#10#13#10#9'SELECT '#13#10#9#9' JD.ID AS JobID'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.P' +
      'art'#13#10#9#9','#39'Appliance'#39' AS ProductLine'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_' +
      'Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_Initial'#13#10#9#9',AJ.DeliveryIns' +
      'tall_Complete'#13#10#9#9',AJ.Finalized_Date'#13#10#9#9',AJ.Finalized_Amount'#13#10#9#9',' +
      'NULL AS Design_Deposit_Amount'#13#10#9#9',NULL AS Design_Deposit_Receive' +
      'd'#13#10#9#9',AJ.Deposit_Invoiced'#13#10#9#9',AJ.Deposit_Received'#13#10#9#9',AJ.Deposit' +
      '_Amount'#13#10#9#9',JD.PreLien_Sent'#13#10#9#9',AJ.PreBill_Sent'#13#10#9#9',AJ.Final_Inv' +
      'oice'#13#10#9#9',AJ.Closed_by_Payment'#13#10#9#9',AJ.DeliveryInstall_Comments'#13#10#9 +
      'FROM PCJobData JD'#13#10#9#9'INNER JOIN Appliance_Jobs AJ ON AJ.JobID = ' +
      'JD.ID'#13#10#9'WHERE (AJ.DeliveryInstall_Complete IS NOT NULL) '#13#10#13#10#9'UNI' +
      'ON ALL'#13#10#13#10#9'SELECT '#13#10#9#9' JD.ID AS JobID'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13 +
      #10#9#9','#39'Solid Surface'#39' AS ProductLine'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_' +
      'Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_Initial'#13#10#9#9',CJ.DeliveryIns' +
      'tall_Complete'#13#10#9#9',CJ.Finalized_Date'#13#10#9#9',CJ.Finalized_Amount'#13#10#9#9',' +
      'NULL AS Design_Deposit_Amount'#13#10#9#9',NULL AS Design_Deposit_Receive' +
      'd'#13#10#9#9',CJ.Deposit_Invoiced'#13#10#9#9',CJ.Deposit_Received'#13#10#9#9',CJ.Deposit' +
      '_Amount'#13#10#9#9',JD.PreLien_Sent'#13#10#9#9',CJ.PreBill_Sent'#13#10#9#9',CJ.Final_Inv' +
      'oice'#13#10#9#9',CJ.Closed_by_Payment'#13#10#9#9',CJ.DeliveryInstall_Comments'#13#10#9 +
      'FROM PCJobData JD'#13#10#9#9'INNER JOIN CounterTop_Jobs CJ ON CJ.JobID =' +
      ' JD.ID'#13#10#9'WHERE (CJ.DeliveryInstall_Complete IS NOT NULL) '#13#10' ) AC' +
      #13#10' '#9'LEFT OUTER JOIN'#13#10#9'('#13#10#9#9'SELECT '#13#10#9#9#9'ID'#13#10#9#9#9',JobID'#13#10#9#9#9',Commen' +
      'ts'#13#10#9#9#9',FollowUpDate'#13#10#9#9'FROM ChangeLog_Accounting CLA'#13#10#9#9'WHERE (' +
      'ID IN '#13#10#9#9#9#9'(SELECT MAX(ID) AS MaxID'#13#10#9#9#9#9' FROM dbo.ChangeLog_Ac' +
      'counting AS CL2'#13#10#9#9#9#9' WHERE (CLA.JobID = JobID)'#13#10#9#9#9#9' GROUP BY J' +
      'obID'#13#10#9#9#9#9')'#13#10#9#9#9'  )'#13#10#9') AS NF ON NF.JobID = AC.JobID'#13#10
    Parameters = <>
    Left = 144
    Top = 240
  end
  object dsDelivery: TDataSource
    DataSet = qryDelivery
    Left = 144
    Top = 296
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 144
    Top = 352
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdDelivery
    PopupMenus = <>
    Left = 316
    Top = 204
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 316
    Top = 259
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdDelivery
      PageNumberFormat = pnfNumeral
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
        '[Date & Time Printed]  [Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '')
      PrinterPage.PageHeader.LeftTitle.Strings = (
        'Delivery Overview')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44144.601504293980000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 144
    Top = 412
  end
end
