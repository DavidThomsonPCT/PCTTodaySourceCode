inherited frmApplianceProvider: TfrmApplianceProvider
  Left = 2104
  Top = 53
  Caption = 'Appliance Provider'
  ClientHeight = 512
  ClientWidth = 583
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 493
    Width = 583
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 583
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 368
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmNoBidReasons.imgList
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
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceProvider
      end
      object btnGridReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnGridReset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceProvider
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
        Caption = 'Print'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 6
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceProvider
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceProvider
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnAddNew: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnAddNew'
        ImageIndex = 1
        OnClick = btnAddNewClick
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
  object grdApplianceProvider: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 583
    Height = 452
    Align = alClient
    TabOrder = 2
    object tvApplianceProvider: TcxGridDBTableView
      OnDblClick = tvApplianceProviderDblClick
      OnEditing = tvApplianceProviderEditing
      DataController.DataSource = dsApplianceProvider
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvApplianceProviderUsedCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvApplianceProviderUsedCount
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmNoBidReasons.styOddRow
      OnCustomDrawColumnHeader = tvApplianceProviderCustomDrawColumnHeader
      object tvApplianceProviderID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvApplianceProviderName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 200
      end
      object tvApplianceProviderWebSite: TcxGridDBColumn
        DataBinding.FieldName = 'WebSite'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvApplianceProviderUsedCount: TcxGridDBColumn
        Caption = 'Used Count'
        DataBinding.FieldName = 'UsedCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
    end
    object lvApplianceProvider: TcxGridLevel
      GridView = tvApplianceProvider
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 46
    Top = 200
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 46
    Top = 246
  end
  inherited tmrCheckUpdate: TTimer
    Left = 46
    Top = 156
  end
  object qryApplianceProvider: TADODataSet
    Connection = dmNoBidReasons.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'AP.ID'#13#10#9',AP.Name'#13#10#9',AP.WebSite'#13#10#9',(SELECT COUNT(ID) AS' +
      ' UsedCount FROM PCJobData JD WHERE JD.ApplianceProviderID = AP.I' +
      'D) AS UsedCount'#13#10'FROM Appliance_Provider AP'#13#10
    Parameters = <>
    Left = 416
    Top = 152
  end
  object dsApplianceProvider: TDataSource
    DataSet = qryApplianceProvider
    Left = 416
    Top = 200
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 168
    Top = 160
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdApplianceProvider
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
        'No Bid Reasons')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44715.550498807870000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 264
    Top = 112
  end
end
