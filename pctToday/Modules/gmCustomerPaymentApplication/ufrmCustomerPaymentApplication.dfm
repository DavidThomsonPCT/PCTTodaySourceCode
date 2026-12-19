inherited frmCustomerPaymentApplication: TfrmCustomerPaymentApplication
  Left = 2104
  Top = 53
  Caption = 'Customer Payment Application'
  ClientHeight = 371
  ClientWidth = 332
  Position = poOwnerFormCenter
  ExplicitWidth = 346
  ExplicitHeight = 411
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 352
    Width = 332
    ExplicitTop = 351
    ExplicitWidth = 328
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 332
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 328
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 297
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCustomerPaymentApplication.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplication
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplication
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
      object btnNew: TToolButton
        Left = 211
        Top = 0
        Hint = 'Create a New Permit P F L'
        Caption = 'New Reason'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewClick
      end
      object ToolButton2: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object grdApplication: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 332
    Height = 311
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 328
    ExplicitHeight = 310
    object tvApplication: TcxGridDBTableView
      OnDblClick = tvApplicationDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvApplicationEditing
      DataController.DataSource = dsApplication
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
      Styles.ContentOdd = dmCustomerPaymentApplication.styOddRow
      OnCustomDrawColumnHeader = tvApplicationCustomDrawColumnHeader
      object tvApplicationID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplicationApplication: TcxGridDBColumn
        Caption = 'Payment Application'
        DataBinding.FieldName = 'Application'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 287
      end
    end
    object lvApplication: TcxGridLevel
      GridView = tvApplication
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 93
    Top = 276
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 124
    Top = 276
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 276
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 156
    Top = 276
  end
  object dsApplication: TDataSource
    DataSet = qryApplication
    Left = 48
    Top = 192
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 160
    Top = 200
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 160
    Top = 136
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdApplication
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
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
      ReportDocument.CreationDate = 45016.580288935180000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryApplication: TFDQuery
    Connection = dmCustomerPaymentApplication.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CustomerPaymentApplication')
    Left = 48
    Top = 136
  end
end
