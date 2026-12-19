inherited frmRequestCauses: TfrmRequestCauses
  Left = 2104
  Top = 53
  Caption = 'Request Causes'
  ClientHeight = 336
  ClientWidth = 371
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 389
  ExplicitHeight = 377
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 317
    Width = 371
    ExplicitTop = 667
    ExplicitWidth = 509
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 371
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 509
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 368
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmRequestCauses.imgList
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
        GridLink = grdRequestCauses
      end
      object btnGridReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnGridReset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequestCauses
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
        GridLink = grdRequestCauses
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequestCauses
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
  object grdRequestCauses: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 371
    Height = 276
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 509
    ExplicitHeight = 626
    object tvRequestCauses: TcxGridDBTableView
      OnDblClick = tvRequestCausesDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvRequestCausesEditing
      DataController.DataSource = dsRequestCauses
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvRequestCausesDescription
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvRequestCausesUsedCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvRequestCausesDescription
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvRequestCausesUsedCount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmRequestCauses.styOddRow
      OnCustomDrawColumnHeader = tvRequestCausesCustomDrawColumnHeader
      object tvRequestCausesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestCausesDescription: TcxGridDBColumn
        Caption = 'Request Causes'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 226
      end
      object tvRequestCausesUsedCount: TcxGridDBColumn
        Caption = 'Used Count'
        DataBinding.FieldName = 'UsedCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
    end
    object lvRequestCauses: TcxGridLevel
      GridView = tvRequestCauses
    end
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
  inherited ApplicationEvents: TApplicationEvents
    Left = 60
    Top = 192
  end
  object qryRequestCauses: TADODataSet
    Connection = dmRequestCauses.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',Description'#13#10#9',(SELECT COUNT(ID) FROM workorder ' +
      'WHERE Request_Cause = Description) AS UsedCount'#13#10'FROM RequestCau' +
      'ses'#13#10'ORDER BY Description'#13#10
    Parameters = <>
    Left = 152
    Top = 104
  end
  object dsRequestCauses: TDataSource
    DataSet = qryRequestCauses
    Left = 176
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 168
    Top = 160
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdRequestCauses
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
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
      ReportDocument.CreationDate = 45511.588192511580000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 152
    Top = 208
  end
end
