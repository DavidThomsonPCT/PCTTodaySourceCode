inherited frmCustomerPayments: TfrmCustomerPayments
  Left = 2104
  Top = 53
  Caption = 'Customer Payments'
  ClientHeight = 656
  ClientWidth = 1209
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1227
  ExplicitHeight = 697
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 637
    Width = 1209
    ExplicitTop = 637
    ExplicitWidth = 1209
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1209
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 258
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCustomerPayments.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCustomerPayments
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCustomerPayments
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
    end
    object GroupBox1: TGroupBox
      Left = 280
      Top = 0
      Width = 241
      Height = 38
      Caption = 'Find Job'
      TabOrder = 1
      object edtJobSearch: TEdit
        Left = 8
        Top = 13
        Width = 230
        Height = 21
        TabOrder = 0
        OnKeyDown = edtJobSearchKeyDown
      end
    end
  end
  object grdCustomerPayments: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1209
    Height = 596
    Align = alClient
    TabOrder = 2
    object tvCustomerPayments: TcxGridDBTableView
      OnDblClick = tvCustomerPaymentsDblClick
      Navigator.Buttons.CustomButtons = <>
      FindPanel.Behavior = fcbFilter
      FindPanel.DisplayMode = fpdmAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvCustomerPaymentsEditing
      DataController.DataSource = dsPayments
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = ',0'
          Kind = skSum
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
      Styles.ContentOdd = dmCustomerPayments.styOddRow
      OnCustomDrawColumnHeader = tvCustomerPaymentsCustomDrawColumnHeader
      object tvCustomerPaymentsID: TcxGridDBColumn
        Caption = 'Payment ID'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCustomerPaymentsJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
      object tvCustomerPaymentsProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCustomerPaymentsProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCustomerPaymentsPaymentMethodID: TcxGridDBColumn
        Caption = 'Payment Method ID'
        DataBinding.FieldName = 'MethodID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCustomerPaymentsProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCustomerPaymentsPaymentReceived: TcxGridDBColumn
        Caption = 'Payment Received'
        DataBinding.FieldName = 'Received'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvCustomerPaymentsMethod: TcxGridDBColumn
        DataBinding.FieldName = 'Method'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPaymentsPaymentAmount: TcxGridDBColumn
        Caption = 'Payment Amount'
        DataBinding.FieldName = 'Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCustomerPaymentsNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxBlobEditProperties'
        Properties.BlobEditKind = bekMemo
        Properties.BlobPaintStyle = bpsText
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCustomerPaymentsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPaymentsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvCustomerPaymentsAmount: TcxGridDBColumn
        DataBinding.FieldName = 'Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvCustomerPaymentsReceived: TcxGridDBColumn
        DataBinding.FieldName = 'Received'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvCustomerPaymentsReference: TcxGridDBColumn
        DataBinding.FieldName = 'Reference'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCustomerPaymentsSupportDocument: TcxGridDBColumn
        Caption = 'Support Document'
        DataBinding.FieldName = 'SupportDocument'
        DataBinding.IsNullValueType = True
        Visible = False
        Width = 250
      end
      object tvCustomerPaymentsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        Width = 150
      end
    end
    object lvCustomerPayments: TcxGridLevel
      GridView = tvCustomerPayments
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 322
    Top = 132
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 359
    Top = 132
  end
  inherited tmrCheckUpdate: TTimer
    Left = 286
    Top = 132
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 395
    Top = 132
  end
  object dsPayments: TDataSource
    DataSet = qryPayments
    Left = 128
    Top = 256
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 104
    Top = 88
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 432
    Top = 132
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdCustomerPayments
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
      ReportDocument.CreationDate = 45019.499366585650000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryPayments: TFDQuery
    Connection = dmCustomerPayments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM CustomerPayment H'
      #9'LEFT OUTER JOIN CustomerPayments D ON D.PaymentID = H.ID'
      #9'LEFT OUTER JOIN CustomerPaymentMethod M ON M.ID = H.MethodID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = D.ProductLineID')
    Left = 128
    Top = 192
  end
end
