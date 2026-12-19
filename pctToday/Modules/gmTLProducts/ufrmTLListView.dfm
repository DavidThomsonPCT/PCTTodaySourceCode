object frmTLListView: TfrmTLListView
  Left = 0
  Top = 0
  Caption = 'List View'
  ClientHeight = 810
  ClientWidth = 1832
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1832
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmTLProducts.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdListView
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdListView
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
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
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
        GridLink = grdListView
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdListView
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
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1832
    Height = 769
    Align = alClient
    Buttons = []
    Caption = 'List View'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdListView: TcxGrid
      Left = 1
      Top = 24
      Width = 1824
      Height = 738
      Align = alClient
      TabOrder = 0
      object tvListView: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsListView
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'RowNumber'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTLProducts.styOddRow
        object tvListViewRowNumber: TcxGridDBColumn
          Caption = 'Row #'
          DataBinding.FieldName = 'RowNumber'
          DataBinding.IsNullValueType = True
        end
        object tvListViewAgglomerate: TcxGridDBColumn
          DataBinding.FieldName = 'Agglomerate'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewBasalt: TcxGridDBColumn
          DataBinding.FieldName = 'Basalt'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewGranite: TcxGridDBColumn
          DataBinding.FieldName = 'Granite'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewLimestone: TcxGridDBColumn
          DataBinding.FieldName = 'Limestone'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewMarble: TcxGridDBColumn
          DataBinding.FieldName = 'Marble'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewPorcelain: TcxGridDBColumn
          DataBinding.FieldName = 'Porcelain'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewQuartz: TcxGridDBColumn
          DataBinding.FieldName = 'Quartz'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewQuartzite: TcxGridDBColumn
          DataBinding.FieldName = 'Quartzite'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewSchist: TcxGridDBColumn
          DataBinding.FieldName = 'Schist'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewSoapstone: TcxGridDBColumn
          DataBinding.FieldName = 'Soapstone'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewTest: TcxGridDBColumn
          DataBinding.FieldName = 'Test'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvListViewTravertine: TcxGridDBColumn
          DataBinding.FieldName = 'Travertine'
          DataBinding.IsNullValueType = True
          Width = 225
        end
      end
      object lvListView: TcxGridLevel
        GridView = tvListView
      end
    end
  end
  object qryListView: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM TLProductSelector')
    Left = 632
    Top = 255
  end
  object dsListView: TDataSource
    DataSet = qryListView
    Left = 632
    Top = 311
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 464
    Top = 12
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdListView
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
        'List View')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45475.443360497690000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 272
    Top = 233
  end
end
