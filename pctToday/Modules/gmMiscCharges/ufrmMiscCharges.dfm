inherited frmMiscCharges: TfrmMiscCharges
  Left = 2104
  Top = 53
  Caption = 'Title'
  ClientHeight = 607
  ClientWidth = 1108
  Position = poOwnerFormCenter
  ExplicitWidth = 1122
  ExplicitHeight = 647
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 588
    Width = 1108
    ExplicitTop = 587
    ExplicitWidth = 1104
  end
  object grdMiscCharges: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1108
    Height = 547
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1104
    ExplicitHeight = 546
    object tvMiscCharges: TcxGridDBTableView
      OnDblClick = tvMiscChargesDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvMiscChargesEditing
      DataController.DataSource = dsMiscCharges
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
      Styles.ContentOdd = dmMiscCharges.styOddRow
      OnCustomDrawColumnHeader = tvMiscChargesCustomDrawColumnHeader
      object tvMiscChargesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargesRequestID: TcxGridDBColumn
        Caption = 'Request ID'
        DataBinding.FieldName = 'RequestID'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargesJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargesWOID: TcxGridDBColumn
        DataBinding.FieldName = 'WOID'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargesAmount: TcxGridDBColumn
        DataBinding.FieldName = 'Amount'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesRevisionNumber: TcxGridDBColumn
        Caption = '# of Revisions'
        DataBinding.FieldName = 'RevisionNumber'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesMiscChargeSendDate: TcxGridDBColumn
        Caption = 'Misc. Charge Send Date'
        DataBinding.FieldName = 'MiscChargeSendDate'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesMiscChargeSendBy: TcxGridDBColumn
        Caption = 'Misc. Charge Send By'
        DataBinding.FieldName = 'MiscChargeSendBy'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesMiscChargeAttachment: TcxGridDBColumn
        Caption = 'Misc. Charge Attachment'
        DataBinding.FieldName = 'MiscChargeAttachment'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesNotes: TcxGridDBColumn
        Caption = 'Misc. Comment'
        DataBinding.FieldName = 'Notes'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesPriceApprovedDate: TcxGridDBColumn
        Caption = 'Price Approval Date'
        DataBinding.FieldName = 'PriceApprovedDate'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesPriceApprovedBy: TcxGridDBColumn
        Caption = 'Price Approval By'
        DataBinding.FieldName = 'PriceApprovedBy'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesPriceApprovedMethod: TcxGridDBColumn
        Caption = 'Price Approval Method'
        DataBinding.FieldName = 'PriceApprovedMethod'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesPriceApprovedAttachment: TcxGridDBColumn
        Caption = 'Confirmation'
        DataBinding.FieldName = 'PriceApprovedAttachment'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesPaymentReferenceNumber: TcxGridDBColumn
        Caption = 'Payment Ref. #'
        DataBinding.FieldName = 'PaymentReferenceNumber'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvMiscCharges: TcxGridLevel
      GridView = tvMiscCharges
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1108
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1104
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMiscCharges.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMiscCharges
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMiscCharges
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
        GridLink = grdMiscCharges
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMiscCharges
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
      end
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
  object dsMiscCharges: TDataSource
    DataSet = qryMiscCharges
    Left = 128
    Top = 256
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
      Component = grdMiscCharges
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
      ReportDocument.CreationDate = 45212.312209618050000000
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
  object qryMiscCharges: TFDQuery
    Connection = dmMiscCharges.conMPCS
    SQL.Strings = (
      'SELECT MC.ID'
      '      ,MC.RequestID'
      '      ,MC.JobID'
      '      ,MC.WOID'
      '      ,MC.Amount'
      '      ,MC.RevisionNumber'
      '      ,MC.MiscChargeSendDate'
      '      ,MC.MiscChargeSendBy'
      '      ,MC.MiscChargeAttachment'
      '      ,MC.Notes'
      '      ,MC.PriceApprovedDate'
      '      ,MC.PriceApprovedBy'
      '      ,MC.PriceApprovedMethod'
      '      ,MC.PriceApprovedAttachment'
      '      ,MC.PaymentReferenceNumber'
      'FROM MiscCharges MC'
      ''
      '')
    Left = 128
    Top = 208
  end
end
