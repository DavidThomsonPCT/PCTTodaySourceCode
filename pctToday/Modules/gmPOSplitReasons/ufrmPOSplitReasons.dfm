inherited frmPOSplitReasons: TfrmPOSplitReasons
  Left = 2104
  Top = 53
  Caption = 'PO Split Reasons'
  ClientHeight = 381
  ClientWidth = 503
  Position = poOwnerFormCenter
  ExplicitWidth = 521
  ExplicitHeight = 422
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 362
    Width = 503
    ExplicitTop = 362
    ExplicitWidth = 900
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 503
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 900
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 297
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPOSplitReasons.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOSplitReasons
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOSplitReasons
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
  object grdPOSplitReasons: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 503
    Height = 321
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 900
    object tvPOSplitReasons: TcxGridDBTableView
      OnDblClick = tvPOSplitReasonsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvPOSplitReasonsEditing
      DataController.DataSource = dsSplitReason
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
      Styles.ContentOdd = dmPOSplitReasons.styOddRow
      OnCustomDrawColumnHeader = tvPOSplitReasonsCustomDrawColumnHeader
      object tvPOSplitReasonsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPOSplitReasonsMaterialLabor: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'MaterialLabor'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Material'
          'Labor')
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPOSplitReasonsSplitReason: TcxGridDBColumn
        Caption = 'Split Reason'
        DataBinding.FieldName = 'SplitReason'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
    end
    object lvPOSplitReasons: TcxGridLevel
      GridView = tvPOSplitReasons
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 54
    Top = 168
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 54
    Top = 190
  end
  inherited tmrCheckUpdate: TTimer
    Left = 54
    Top = 132
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 52
    Top = 240
  end
  object qrySplitReason: TADODataSet
    Connection = dmPOSplitReasons.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM _MTO_Split_Reasons'
    FieldDefs = <
      item
        Name = 'ID'
        Attributes = [faReadonly, faFixed]
        DataType = ftInteger
      end
      item
        Name = 'MaterialLabor'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'SplitReason'
        DataType = ftString
        Size = 150
      end>
    Parameters = <>
    StoreDefs = True
    Left = 120
    Top = 104
  end
  object dsSplitReason: TDataSource
    DataSet = qrySplitReason
    Left = 120
    Top = 152
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 208
    Top = 264
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 288
    Top = 128
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPOSplitReasons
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
      ReportDocument.CreationDate = 44931.580427592590000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
