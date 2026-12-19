inherited frmPOOverviewReport: TfrmPOOverviewReport
  Left = 1980
  Top = 25
  Caption = 'PO Overview Report'
  ClientHeight = 728
  ClientWidth = 997
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1015
  ExplicitHeight = 769
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 709
    Width = 997
    ExplicitTop = 709
    ExplicitWidth = 997
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 997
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
    ClientRectRight = 993
    ClientRectTop = 24
  end
  object grdOverview: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 997
    Height = 644
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvOverview: TcxGridDBTableView
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsOverview
      DataController.KeyFieldNames = 'JobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOverviewJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewPOAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOverviewJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewPOAmount
        end>
      DataController.OnCompare = tvOverviewDataControllerCompare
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
      Styles.ContentOdd = dmPOOverviewReport.styOddRow
      OnCustomDrawColumnHeader = tvOverviewCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvOverviewCustomDrawGroupCell
      object tvOverviewJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewJobNum: TcxGridDBColumn
        Caption = 'Job#'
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
      object tvOverviewPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvOverviewProductline: TcxGridDBColumn
        DataBinding.FieldName = 'Productline'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOverviewPOID: TcxGridDBColumn
        DataBinding.FieldName = 'POID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvOverviewPONum: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewSplitCount: TcxGridDBColumn
        Caption = 'Part Count'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewJobInHouseLabor: TcxGridDBColumn
        Caption = 'Job In House Labor'
        DataBinding.FieldName = 'JobInHouseLabor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvOverviewPOInhouseVendor: TcxGridDBColumn
        Caption = 'PO In House Vendor'
        DataBinding.FieldName = 'POInhouseVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvOverviewOperationsPOStage: TcxGridDBColumn
        Caption = 'Operations PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 160
      end
      object tvOverviewOperationsPOStageDate: TcxGridDBColumn
        Caption = 'Operations PO Stage Date'
        DataBinding.FieldName = 'OperationsPOStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPOsPOType: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvOverviewOperationsLateRegular: TcxGridDBColumn
        Caption = 'Operations Late\Regular'
        DataBinding.FieldName = 'OperationsLateRegular'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvOverviewPOAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'POAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOverviewCabSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewProductSalesRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewPOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvOverviewProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOverviewVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewProductLineVendor: TcxGridDBColumn
        Caption = 'Product Line Vendor'
        DataBinding.FieldName = 'ProductLineVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewSentToVendorDate: TcxGridDBColumn
        Caption = 'Sent To Vendor Date'
        DataBinding.FieldName = 'SentToVendorDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForRowLayout = bTrue
        Width = 68
      end
      object tvOverviewSentToVendorBy: TcxGridDBColumn
        Caption = 'Sent To Vendor By'
        DataBinding.FieldName = 'SentToVendorBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewAckByVendorDate: TcxGridDBColumn
        Caption = 'Ack By Vendor Date'
        DataBinding.FieldName = 'AckByVendorDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewAckByVendorBy: TcxGridDBColumn
        Caption = 'Ack By Vendor By'
        DataBinding.FieldName = 'AckByVendorBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewPOCompleteDate: TcxGridDBColumn
        Caption = 'PO Complete Date'
        DataBinding.FieldName = 'POCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewJobPOOrderComplete: TcxGridDBColumn
        DataBinding.FieldName = 'JobPOOrderComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewSchedMaterialDelivery: TcxGridDBColumn
        Caption = 'Sched. Material Delivery'
        DataBinding.FieldName = 'SchedMaterialDelivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewEstimatedArrivalDate: TcxGridDBColumn
        Caption = 'Estimated Arrival Date'
        DataBinding.FieldName = 'EstimatedArrivalDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewMaterialReceivedDate: TcxGridDBColumn
        Caption = 'Material Received Date'
        DataBinding.FieldName = 'MaterialReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewMaterialReceivedBy: TcxGridDBColumn
        Caption = 'Material Received By'
        DataBinding.FieldName = 'MaterialReceivedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewMaterialDeliveredDate: TcxGridDBColumn
        Caption = 'Material Delivered Date'
        DataBinding.FieldName = 'MaterialDeliveredDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewMaterialDeliveredBy: TcxGridDBColumn
        Caption = 'Material Delivered By'
        DataBinding.FieldName = 'MaterialDeliveredBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewLatePOBy: TcxGridDBColumn
        Caption = 'Late PO By'
        DataBinding.FieldName = 'LatePOBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewLatePODate: TcxGridDBColumn
        Caption = 'Late PO Date'
        DataBinding.FieldName = 'LatePODate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewLatePOReason: TcxGridDBColumn
        Caption = 'Late PO Reason'
        DataBinding.FieldName = 'LatePOReason'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOverviewInvoiceReceivedDate: TcxGridDBColumn
        Caption = 'Invoice Received Date'
        DataBinding.FieldName = 'InvoiceReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewInvoiceReceivedBy: TcxGridDBColumn
        Caption = 'Invoice Received By'
        DataBinding.FieldName = 'InvoiceReceivedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewAutoAccruedDate: TcxGridDBColumn
        Caption = 'Auto Accrued Date'
        DataBinding.FieldName = 'AutoAccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewAccruedDate: TcxGridDBColumn
        Caption = 'Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvOverviewPaidBy: TcxGridDBColumn
        Caption = 'Paid By'
        DataBinding.FieldName = 'PaidBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.UsePrefix = upNever
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 450
      end
      object tvOverviewWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvOverviewWorkOrderType: TcxGridDBColumn
        Caption = 'Work Order Type'
        DataBinding.FieldName = 'WorkOrderType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object lvOverview: TcxGridLevel
      GridView = tvOverview
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 997
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 516
      Height = 38
      Align = alNone
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmPOOverviewReport.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TToolButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefresh'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
      end
      object btnResetFilters: TToolButton
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default Settings'
        Caption = 'btnResetFilters'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetFiltersClick
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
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
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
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
        GridLink = grdOverview
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnExport'
        ImageIndex = 15
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton3: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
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
      object ToolButton7: TToolButton
        Left = 508
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 618
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 650
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 586
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 172
    Top = 216
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdOverview
    PopupMenus = <>
    Left = 428
    Top = 188
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 428
    Top = 243
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdOverview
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
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 680
    Top = 4
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 714
    Top = 4
  end
  object dsOverview: TDataSource
    DataSet = qryOverview
    Left = 50
    Top = 224
  end
  object qryOverview: TADODataSet
    Connection = dmPOOverviewReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)' +
      #13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(Sp' +
      'litNumber) FROM _MTO_PurchaseOrders WHERE SplitNumber > 1 GROUP ' +
      'BY ISNULL(PONumMain, PO_Num)'#13#10#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',JD.JobNum'#13 +
      #10#9',JD.Part'#13#10#9',CAST(PL.SortOrder AS VARCHAR(4))+ '#39' - '#39'+PL.Product' +
      'Line AS Productline'#13#10#9',PO.PO_Num AS POID'#13#10#9',ISNULL(PO.PONumMain,' +
      ' PO.PO_Num) AS PONum'#13#10#9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of ' +
      '1'#39' ELSE  CAST(PO.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSp' +
      'lit AS VARCHAR(10)) END AS SplitCount'#13#10#9',CASE WHEN ISNULL(UN.InH' +
      'ouseLabor, 0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS JobInHouseLabor'#13#10#9 +
      ',CASE WHEN ISNULL(PO.VendorID,0) = 148 THEN '#39'Yes'#39' ELSE '#39'No'#39' END ' +
      'AS POInhouseVendor'#13#10#9',POL.Stage'#13#10#9',POL.ReportDate AS OperationsP' +
      'OStageDate'#13#10#9',PO.SplitNumber'#13#10#9',PO.InstallPO AS POType'#13#10' '#9',CASE ' +
      'WHEN PO.Date_Issued > PO.CompleteDate THEN '#39'Late'#39'ELSE '#39'Regular'#39' ' +
      'END AS OperationsLateRegular'#13#10#9',ISNULL(V.CompanyName, PO.Vendor)' +
      ' AS Vendor'#13#10#9',PO.Description'#13#10#9',PO.Amount AS POAmount'#13#10#9',C.Name ' +
      'AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location AS City'#13#10#9',JD.Sa' +
      'les_Initial AS CabSalesRep'#13#10#9',UN.ProductSalesRep'#13#10#9',POC.POCatego' +
      'ry'#13#10#9',PO.ProductLineID'#13#10#9',PO.Department'#13#10#9',PO.VendorID'#13#10#9',CASE W' +
      'HEN PO.ProductLineID IN (2,3,4,5,6,7,8,9) THEN VPL.CompanyName E' +
      'LSE PO.Vendor END AS ProductLineVendor'#13#10#9',PO.Issued_By'#13#10#9',CAST(C' +
      'AST(POL.ReportDate AS DATE) AS DATETIME)  AS ReportDate'#13#10#9',PO.Se' +
      'ntToVendorDate'#13#10#9',PO.SentToVendorBy'#13#10#9',PO.AckByVendorDate'#13#10#9',PO.' +
      'AckByVendorBy'#13#10#9',PO.CompleteDate AS POCompleteDate'#13#10#9',UN.JobPOOr' +
      'derComplete'#13#10#9',PO.CompleteBy'#13#10#9',PJS.MaterialDeliveryDate AS Sche' +
      'dMaterialDelivery'#13#10#9',PO.EstimatedArrivalDate'#13#10#9',PO.MaterialRecei' +
      'vedDate'#13#10#9',PO.MaterialReceivedBy'#13#10#9',PO.MaterialDeliveredDate'#13#10#9',' +
      'PO.MaterialDeliveredBy'#13#10#9',PO.CancelledDate'#13#10#9',PO.CancelledBy'#13#10#9',' +
      'PO.CancelledReason'#13#10#9',PO.LatePOBy'#13#10#9',PO.LatePODate'#13#10#9',PO.LatePOR' +
      'eason'#13#10#9',PO.InvoiceReceivedDate'#13#10#9',PO.InvoiceReceivedBy'#13#10#9',CAST(' +
      'RIGHT('#39'00'#39' + CAST(MONTH(CASE WHEN CostDate IS NOT NULL THEN Cost' +
      'Date WHEN CostDate IS NULL'#13#10#9#9#9#9#9#9#9'AND ISNULL(PO.Date_Issued, 0)' +
      ' <= ISNULL(InstallCompleted, 0) THEN InstallCompleted END) AS VA' +
      'RCHAR(2)), 2) + '#39'/01/'#39' + RIGHT('#39'0000'#39' + CAST(YEAR(CASE WHEN Cost' +
      'Date IS NOT NULL THEN CostDate WHEN CostDate IS NULL'#13#10#9#9#9#9#9#9#9'AND' +
      ' ISNULL(PO.Date_Issued, 0) <= ISNULL(InstallCompleted, 0) THEN I' +
      'nstallCompleted END) AS VARCHAR(4)), 4) AS DATETIME) AS AutoAccr' +
      'uedDate'#13#10#9',PO.CostDate AS AccruedDate'#13#10#9',PO.PaidDate'#13#10#9',PO.PaidB' +
      'y'#13#10#9',JD.JobFolderLink'#13#10#9',PO.WOID'#13#10#9',W.WorkOrderType'#13#10#13#10'FROM '#13#10#9'(' +
      #13#10#9'SELECT PO_Num, JobID, ProductLineID, '#39'01 - PO Issued'#39' AS Stag' +
      'e, [Date_Issued] AS ReportDate'#13#10#9'FROM _MTO_PurchaseOrders '#13#10#9'WHE' +
      'RE isnull([InstallPO], (0)) = (1) AND [Date_Issued] IS NOT NULL'#13 +
      #10#9'UNION ALL'#13#10#9'SELECT PO_Num, JobID, ProductLineID, '#39'02 - PO Sent' +
      ' to Vendor'#39' AS Stage, [SentToVendorDate] '#13#10#9'FROM _MTO_PurchaseOr' +
      'ders '#13#10#9'WHERE isnull([InstallPO], (0)) = (1) AND [SentToVendorDa' +
      'te] IS NOT NULL '#13#10#9'UNION ALL'#13#10#9'SELECT PO_Num, JobID, ProductLine' +
      'ID, '#39'11 - PO Cancelled'#39' AS Stage, [CancelledDate]'#13#10#9'FROM _MTO_Pu' +
      'rchaseOrders '#13#10#9'WHERE isnull([InstallPO], (0)) = (0) AND [Cancel' +
      'ledDate] IS NOT NULL '#13#10#9'UNION ALL'#13#10#9'SELECT PO_Num, JobID, Produc' +
      'tLineID, '#39'06 - PO Material Del. to Job'#39' AS Stage, [MaterialDeliv' +
      'eredDate]'#13#10#9'FROM _MTO_PurchaseOrders '#13#10#9'WHERE isnull([InstallPO]' +
      ', (0)) = (0) AND [MaterialDeliveredDate] IS NOT NULL '#13#10#9'UNION AL' +
      'L'#13#10#9'SELECT PO_Num, JobID, ProductLineID,  '#39'05 - PO Material Rece' +
      'ived'#39' AS Stage, [MaterialReceivedDate]'#13#10#9'FROM _MTO_PurchaseOrder' +
      's '#13#10#9'WHERE isnull([InstallPO], (0)) = (0) AND [MaterialReceivedD' +
      'ate] IS NOT NULL'#13#10#9'UNION ALL'#13#10#9'SELECT PO_Num, JobID, ProductLine' +
      'ID, '#39'04 - PO Complete'#39' AS Stage, [CompleteDate]'#13#10#9'FROM _MTO_Purc' +
      'haseOrders '#13#10#9'WHERE isnull([InstallPO], (0)) = (0) AND [Complete' +
      'Date] IS NOT NULL '#13#10#9'UNION ALL'#13#10#9'SELECT PO_Num, JobID, ProductLi' +
      'neID, '#39'03 - PO Ack. by Vendor'#39' AS Stage, [AckByVendorDate]'#13#10#9'FRO' +
      'M _MTO_PurchaseOrders '#13#10#9'WHERE isnull([InstallPO], (0)) = (0) AN' +
      'D [AckByVendorDate] IS NOT NULL '#13#10#9'UNION ALL'#13#10#9'SELECT PO_Num, Jo' +
      'bID, ProductLineID, '#39'02 - PO Sent to Vendor'#39' AS Stage, [SentToVe' +
      'ndorDate] '#13#10#9'FROM _MTO_PurchaseOrders '#13#10#9'WHERE isnull([InstallPO' +
      '], (0)) = (0) AND [SentToVendorDate] IS NOT NULL '#13#10#9'UNION ALL'#13#10#9 +
      'SELECT PO_Num, JobID, ProductLineID, '#39'01 - PO Issued'#39' AS Stage, ' +
      '[Date_Issued]'#13#10#9'FROM _MTO_PurchaseOrders '#13#10#9'WHERE isnull([Instal' +
      'lPO], (0)) = (0) AND [Date_Issued] IS NOT NULL '#13#10#9'UNION ALL'#13#10#9'SE' +
      'LECT PO_Num, JobID, ProductLineID, '#39'11 - PO Cancelled'#39' AS Stage,' +
      ' [CancelledDate]'#13#10#9'FROM _MTO_PurchaseOrders '#13#10#9'WHERE isnull([Ins' +
      'tallPO], (0)) = (1) AND [CancelledDate] IS NOT NULL '#13#10#9'UNION ALL' +
      #13#10#9'SELECT PO_Num, JobID, ProductLineID, '#39'08 - Install Complete'#39' ' +
      'AS Stage, [InstallCompleteDate]'#13#10#9'FROM _MTO_PurchaseOrders '#13#10#9'WH' +
      'ERE isnull([InstallPO], (0)) = (1) AND [InstallCompleteDate] IS ' +
      'NOT NULL '#13#10#9'UNION ALL'#13#10#9'SELECT PO_Num, JobID, ProductLineID, '#39'07' +
      ' - Install Start'#39' AS Stage, [InstallStartDate]'#13#10#9'FROM _MTO_Purch' +
      'aseOrders '#13#10#9'WHERE isnull([InstallPO], (0)) = (1) AND [InstallSt' +
      'artDate] IS NOT NULL '#13#10#9'UNION ALL'#13#10#9'SELECT PO_Num, JobID, Produc' +
      'tLineID, '#39'06 - PO Material Del. to Job'#39' AS Stage, [MaterialDeliv' +
      'eredDate]'#13#10#9'FROM _MTO_PurchaseOrders '#13#10#9'WHERE isnull([InstallPO]' +
      ', (0)) = (1) AND [MaterialDeliveredDate] IS NOT NULL '#13#10#9'UNION AL' +
      'L'#13#10#9'SELECT PO_Num, JobID, ProductLineID, '#39'05 - PO Material Recei' +
      'ved'#39' AS Stage, [MaterialReceivedDate]'#13#10#9'FROM _MTO_PurchaseOrders' +
      ' '#13#10#9'WHERE isnull([InstallPO], (0)) = (1) AND [MaterialReceivedDa' +
      'te] IS NOT NULL '#13#10#9'UNION ALL'#13#10#9'SELECT PO_Num, JobID, ProductLine' +
      'ID, '#39'04 - PO Complete'#39' AS Stage, [CompleteDate]'#13#10#9'FROM _MTO_Purc' +
      'haseOrders '#13#10#9'WHERE isnull([InstallPO], (0)) = (1) AND [Complete' +
      'Date] IS NOT NULL '#13#10#9'UNION ALL'#13#10#9'SELECT PO_Num, JobID, ProductLi' +
      'neID, '#39'03 - PO Ack. by Vendor'#39'AS Stage, [AckByVendorDate]'#13#10#9'FROM' +
      ' _MTO_PurchaseOrders '#13#10#9'WHERE isnull([InstallPO], (0)) = (1) AND' +
      ' [AckByVendorDate] IS NOT NULL'#13#10#9') POL'#13#10'INNER JOIN dbo._MTO_Purc' +
      'haseOrders AS PO ON PO.PO_Num = POL.PO_Num AND PO.ProductLineID ' +
      '= POL.ProductLineID'#13#10'LEFT OUTER JOIN ('#13#10#9'SELECT PC.ID AS Product' +
      'ID'#13#10#9#9',PC.ID AS JobID'#13#10#9#9',PC.Committed_Delivery_Date AS Committe' +
      'dDeliveryDate'#13#10#9#9',PC.Shipped AS ShippedDate'#13#10#9#9',PC.Closed_by_Cab' +
      'Install AS InstallCompleted'#13#10#9#9',NULL AS JobPOOrderComplete'#13#10#9#9',P' +
      'C.Sales_Initial AS ProductSalesRep'#13#10#9#9',1 AS ProductlineID'#13#10#9#9',NU' +
      'LL AS InHouseLabor'#13#10#9#9',S.CabinetJobStage AS Stage'#13#10#9#9',S.CabinetJ' +
      'obStageDate AS StageDate'#13#10#9'FROM dbo.PCJobData AS PC'#13#10#9'INNER JOIN' +
      ' dbo.vCabinetStage AS S ON S.ID = PC.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELE' +
      'CT P.ID AS ProductID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled' +
      ' AS CommittedDeliveryDate'#13#10#9#9',P.DeliveryInstall_Complete AS Ship' +
      'pedDate'#13#10#9#9',P.InstallInspected_Complete AS InstallCompleted'#13#10#9#9',' +
      'P.OrderComplete_Date AS JobPOOrderComplete'#13#10#9#9',P.SalesRep AS Pro' +
      'ductSalesRep'#13#10#9#9',2 AS ProductLineID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.App' +
      'lianceStage AS Stage'#13#10#9#9',S.ApplianceStageDate AS StageDate'#13#10#9'FRO' +
      'M dbo.Appliance_Jobs AS P'#13#10#9'INNER JOIN dbo.vApplianceStage AS S ' +
      'ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P' +
      '.DeliveryInstall_Scheduled AS CommittedDeliveryDate'#13#10#9#9',P.Delive' +
      'ryInstall_Complete AS ShippedDate'#13#10#9#9',P.InstallInspected_Complet' +
      'e AS InstallCompleted'#13#10#9#9',P.OrderComplete_Date AS JobPOOrderComp' +
      'lete'#13#10#9#9',P.SalesRep AS ProductSalesRep'#13#10#9#9',3 AS ProductLineID'#13#10#9 +
      #9',P.InHouseLabor'#13#10#9#9',S.CounterTopStage AS Stage'#13#10#9#9',S.CounterTop' +
      'StageDate AS StageDate'#13#10#9'FROM dbo.CounterTop_Jobs AS P'#13#10#9'INNER J' +
      'OIN dbo.vCounterTopStage AS S ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10 +
      #9'SELECT P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled AS Comm' +
      'ittedDeliveryDate'#13#10#9#9',P.DeliveryInstall_Complete AS ShippedDate'#13 +
      #10#9#9',P.InstallInspected_Complete AS InstallCompleted'#13#10#9#9',NULL AS ' +
      'JobPOOrderComplete'#13#10#9#9',P.SalesRep AS ProductSalesRep'#13#10#9#9',4 AS Pr' +
      'oductLineID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.FloorStage AS Stage'#13#10#9#9',S.F' +
      'loorStageDate AS StageDate'#13#10#9'FROM dbo.Floor_Jobs AS P'#13#10#9'INNER JO' +
      'IN dbo.vFloorStage AS S ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELEC' +
      'T P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled AS CommittedD' +
      'eliveryDate'#13#10#9#9',P.DeliveryInstall_Complete AS ShippedDate'#13#10#9#9',P.' +
      'InstallInspected_Complete AS InstallCompleted'#13#10#9#9',P.OrderComplet' +
      'e_Date AS JobPOOrderComplete'#13#10#9#9',P.SalesRep AS ProductSalesRep'#13#10 +
      #9#9',5 AS ProductLineID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.TileStage AS Stag' +
      'e'#13#10#9#9',S.TileStageDate AS StageDate'#13#10#9'FROM dbo.Tile_Jobs AS P'#13#10#9'I' +
      'NNER JOIN dbo.vTileStage AS S ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10 +
      #9'SELECT P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled AS Comm' +
      'ittedDeliveryDate'#13#10#9#9',P.DeliveryInstall_Complete AS ShippedDate'#13 +
      #10#9#9',P.InstallInspected_Complete AS InstallCompleted'#13#10#9#9',P.OrderC' +
      'omplete_Date AS JobPOOrderComplete'#13#10#9#9',P.SalesRep AS ProductSale' +
      'sRep'#13#10#9#9',6 AS ProductLineID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.WoodStage A' +
      'S Stage'#13#10#9#9',S.WoodStageDate AS StageDate'#13#10#9'FROM dbo.Wood_Jobs AS' +
      ' P'#13#10#9'INNER JOIN dbo.vWoodStage AS S ON S.ID = P.ID'#13#10#9#13#10#9'UNION AL' +
      'L'#13#10#9#13#10#9'SELECT P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled A' +
      'S CommittedDeliveryDate'#13#10#9#9',P.DeliveryInstall_Complete AS Shippe' +
      'dDate'#13#10#9#9',P.InstallInspected_Complete AS InstallCompleted'#13#10#9#9',P.' +
      'OrderComplete_Date AS JobPOOrderComplete'#13#10#9#9',P.SalesRep AS Produ' +
      'ctSalesRep'#13#10#9#9',7 AS ProductLineID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.Carpe' +
      'tStage AS Stage'#13#10#9#9',S.CarpetStageDate AS StageDate'#13#10#9'FROM dbo.Ca' +
      'rpet_Jobs AS P'#13#10#9'INNER JOIN dbo.vCarpetStage AS S ON S.ID = P.ID' +
      #13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInsta' +
      'll_Scheduled AS CommittedDeliveryDate'#13#10#9#9',P.DeliveryInstall_Comp' +
      'lete AS ShippedDate'#13#10#9#9',P.InstallInspected_Complete AS InstallCo' +
      'mpleted'#13#10#9#9',P.OrderComplete_Date AS JobPOOrderComplete'#13#10#9#9',P.Sal' +
      'esRep AS ProductSalesRep'#13#10#9#9',9 AS ProductLineID'#13#10#9#9',P.InHouseLab' +
      'or'#13#10#9#9',S.DesignStage AS Stage'#13#10#9#9',S.DesignStageDate AS StageDate' +
      #13#10#9'FROM dbo.Design_Jobs AS P'#13#10#9'INNER JOIN dbo.vDesignStage AS S ' +
      'ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P' +
      '.DeliveryInstall_Scheduled AS CommittedDeliveryDate'#13#10#9#9',P.Delive' +
      'ryInstall_Complete AS ShippedDate'#13#10#9#9',P.InstallInspected_Complet' +
      'e AS InstallCompleted'#13#10#9#9',P.OrderComplete_Date AS JobPOOrderComp' +
      'lete'#13#10#9#9',P.SalesRep AS ProductSalesRep'#13#10#9#9',8 AS ProductLineID'#13#10#9 +
      #9',P.InHouseLabor'#13#10#9#9',S.WindowStage AS Stage'#13#10#9#9',S.WindowStageDat' +
      'e AS StageDate'#13#10#9'FROM dbo.Window_Jobs AS P'#13#10#9'INNER JOIN dbo.vWin' +
      'dowStage AS S ON S.ID = P.ID'#13#10#9') AS UN ON PO.JobID = UN.JobID'#13#10#9 +
      'AND COALESCE(PO.ProductLineID, 1) = UN.ProductlineID'#13#10'LEFT OUTER' +
      ' JOIN dbo.PCJobData AS JD ON PO.JobID = JD.ID'#13#10'LEFT OUTER JOIN C' +
      'ontractor C ON C.ID = JD.ContractorID'#13#10'LEFT OUTER JOIN dbo.Produ' +
      'ctLine AS PL ON PL.ID = PO.ProductLineID'#13#10'LEFT OUTER JOIN @TABLE' +
      ' T ON T.PONum = ISNULL(PO.PONumMain, PO.PO_Num)'#13#10'LEFT OUTER JOIN' +
      ' ('#13#10#9'SELECT V.VendorID'#13#10#9#9',V.CompanyName'#13#10#9#9',VP.ProductLineID'#13#10#9 +
      'FROM dbo.Vendor AS V'#13#10#9'LEFT OUTER JOIN dbo.VendorProductLines AS' +
      ' VP ON VP.VendorID = V.VendorID'#13#10#9'LEFT OUTER JOIN dbo.ProductLin' +
      'e AS PL ON PL.ID = VP.ProductLineID'#13#10#9') AS VPL ON VPL.VendorID =' +
      ' PO.VendorID'#13#10#9'AND VPL.ProductLineID = PO.ProductLineID'#13#10'LEFT OU' +
      'TER JOIN dbo.Vendor AS V ON V.VendorID = PO.VendorID'#13#10'LEFT OUTER' +
      ' JOIN ('#13#10#9'SELECT PWO.ID'#13#10#9#9',PWO.TypeID'#13#10#9#9',WT.Description AS Wor' +
      'kOrderType'#13#10#9'FROM dbo.ProductWorkOrders AS PWO'#13#10#9'INNER JOIN dbo.' +
      'ProductWOType AS WT ON PWO.TypeID = WT.ID'#13#10#9') AS W ON W.ID = PO.' +
      'WOID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT ID'#13#10#9#9#9',PO_Num'#13#10#9#9#9',Comments'#13 +
      #10#9#9#9',NextFollowUp'#13#10#9#9'FROM _MTO_PO_Followup AS CL1'#13#10#9#9'WHERE ('#13#10#9#9 +
      #9#9'ID = ('#13#10#9#9#9#9#9'SELECT MAX(ID) AS MaxID'#13#10#9#9#9#9#9'FROM dbo._MTO_PO_Fo' +
      'llowup AS CL2'#13#10#9#9#9#9#9'WHERE (CL1.PO_Num = PO_Num)'#13#10#9#9#9#9#9'GROUP BY P' +
      'O_Num'#13#10#9#9#9#9#9')'#13#10#9#9#9#9')'#13#10#9#9') AS NF ON PO.PO_Num = NF.PO_Num'#13#10#13#10'LEFT' +
      ' OUTER JOIN'#13#10#9'(SELECT PO_Num'#13#10#9#9',COUNT(*) AS ItemCount'#13#10#9#9',SUM(C' +
      'ASE WHEN ScanInDate IS NULL THEN 0 ELSE 1 END) AS ReceivedCount ' +
      #13#10#9#9',SUM(CASE WHEN ScanOutDate IS NULL THEN 0 ELSE 1 END) AS Del' +
      'iveredCount'#13#10#9'FROM _MTO_PurchaseOrders_Items'#13#10#9'WHERE CancelledDa' +
      'te IS NULL'#13#10#9'GROUP BY PO_Num) I ON I.PO_Num = PO.PO_Num'#13#10'LEFT OU' +
      'TER JOIN _vMTO_POCategory POC ON POC.PO_Num = PO.PO_Num'#13#10'LEFT OU' +
      'TER JOIN dbo.ProductJobSchedule AS PJS ON PJS.JobID = PO.JobID'#13#10 +
      #9'AND PJS.ProjectID = JD.ProjectID'#13#10#9'AND PJS.ProductLineID = PO.P' +
      'roductLineID'#13#10'WHERE PO.ProductLineID IN (2,3,4,5,6,7,8,9) '#13#10#9'AND' +
      ' CONVERT(VARCHAR(10),POL.ReportDate,120) '#13#10#9'BETWEEN CONVERT(VARC' +
      'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 44927d
      end
      item
        Name = 'EndDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 45291d
      end>
    Left = 48
    Top = 176
  end
end
