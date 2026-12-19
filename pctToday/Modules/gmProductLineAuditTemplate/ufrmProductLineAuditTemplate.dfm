inherited frmProductLineAuditTemplate: TfrmProductLineAuditTemplate
  Left = 2104
  Top = 53
  Caption = 'Product Line Audit Template'
  ClientHeight = 802
  ClientWidth = 1304
  Position = poOwnerFormCenter
  ExplicitWidth = 1318
  ExplicitHeight = 842
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 783
    Width = 1304
    ExplicitTop = 782
    ExplicitWidth = 1300
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1304
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1300
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 360
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductLineAuditTemplate.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTemplate
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTemplate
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
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreview'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object btnPrintSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPrintSetup'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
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
        Caption = 'btnCollapse'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTemplate
      end
      object btnExpand: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpand'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTemplate
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnNew'
        ImageIndex = 7
        OnClick = btnNewClick
      end
      object ToolButton5: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object grdTemplate: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1304
    Height = 742
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1300
    ExplicitHeight = 741
    object tvTemplate: TcxGridDBTableView
      OnDblClick = tvTemplateDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvTemplateEditing
      DataController.DataSource = dsTemplate
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductLineAuditTemplate.styOddRow
      OnCustomDrawColumnHeader = tvTemplateCustomDrawColumnHeader
      object tvTemplateID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvTemplateProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'sProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Cabinet'
          'Appliance'
          'Solid Surface'
          'Flooring'
          'Design Service'
          'Window Covering')
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvTemplateProductLineStylesGetContentStyle
        Width = 103
      end
      object tvTemplateStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'sStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Bid'
          'Sold'
          'Finalized')
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 100
      end
      object tvTemplateSortOrder: TcxGridDBColumn
        Caption = 'Sort Order'
        DataBinding.FieldName = 'SortOrder'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 55
      end
      object tvTemplateDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvTemplateExplaination: TcxGridDBColumn
        DataBinding.FieldName = 'Explaination'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvTemplateEffectiveDate: TcxGridDBColumn
        Caption = 'Effective Date'
        DataBinding.FieldName = 'EffectiveDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTemplateClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTemplateLinkToDoc: TcxGridDBColumn
        Caption = 'Audit Doc Link'
        DataBinding.FieldName = 'LinkToDoc'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvTemplate: TcxGridLevel
      GridView = tvTemplate
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 86
    Top = 272
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 142
  end
  inherited tmrCheckUpdate: TTimer
    Left = 86
    Top = 212
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 196
    Top = 208
  end
  object qryTemplate: TADODataSet
    Connection = dmProductLineAuditTemplate.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10#9',CASE '#13#10#9#9'WHEN ProductLine = '#39'Cabinets'#39' THEN '#39'01 - C' +
      'abinets'#39#13#10#9#9'WHEN ProductLine = '#39'Appliance'#39' THEN '#39'02 - Appliance'#39 +
      #13#10#9#9'WHEN ProductLine = '#39'Solid Surface'#39' THEN '#39'03 - Solid Surface'#39 +
      #13#10#9#9'WHEN ProductLine = '#39'Counter / Floor'#39' THEN '#39'04 - Counter / Fl' +
      'oor'#39#13#10#9#9'WHEN ProductLine = '#39'Tile'#39' THEN '#39'05 - Tile'#39#13#10#9#9'WHEN Produ' +
      'ctLine = '#39'Wood'#39' THEN '#39'06 - Wood'#39#13#10#9#9'WHEN ProductLine = '#39'Carpet'#39' ' +
      'THEN '#39'07 - Carpet'#39#13#10#9#9'WHEN ProductLine = '#39'Design Services'#39' THEN ' +
      #39'08 - Design Services'#39#13#10#9#9'WHEN ProductLine = '#39'Window Covering'#39' T' +
      'HEN '#39'09 - Window Covering'#39#13#10#9'END AS sProductLine'#13#10#9',CASE'#13#10#9#9'WHEN' +
      ' Stage = '#39'Bid'#39' THEN '#39'01 - Bid'#39#13#10#9#9'WHEN Stage = '#39'Sold'#39' THEN '#39'02 -' +
      ' Sold'#39#13#10#9#9'WHEN Stage = '#39'Finalized'#39' THEN '#39'03 - Finalized'#39#13#10#9'end A' +
      's sStage'#13#10'FROM ProductLineAuditTemplate'
    Parameters = <>
    Left = 344
    Top = 176
  end
  object dsTemplate: TDataSource
    DataSet = qryTemplate
    Left = 344
    Top = 232
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 190
    Top = 128
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdTemplate
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Product Line Audit Template')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45079.596468750000000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 432
    Top = 352
  end
end
