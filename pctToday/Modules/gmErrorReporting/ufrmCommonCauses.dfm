inherited frmCommonCauses: TfrmCommonCauses
  Left = 2123
  Top = 18
  Caption = 'Common Causes'
  ClientHeight = 997
  ClientWidth = 1272
  WindowState = wsMaximized
  ExplicitWidth = 1290
  ExplicitHeight = 1038
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 978
    Width = 1272
    ExplicitTop = 978
    ExplicitWidth = 1272
  end
  object tlbrButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1272
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 44
    Caption = 'tlbrButtons'
    DrawingStyle = dsGradient
    Images = dmErrors.imgLstButtonGlyphs
    TabOrder = 1
    object btnRefresh: TPCTRefreshButton
      Left = 0
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'btnRefresh'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object btnReset: TPCTResetGrid
      Left = 44
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'btnReset'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object Separator1: TToolButton
      Left = 88
      Top = 0
      Width = 8
      Caption = 'Separator1'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnPrint: TPCTPrint
      Left = 96
      Top = 0
      Hint = 'Print'
      Caption = 'btnPrint'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object btnPrintPreview: TPCTPrintPreview
      Left = 140
      Top = 0
      Hint = 'Print Preview'
      Caption = 'btnPrintPreview'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object btnPageSetup: TPCTPageSetup
      Left = 184
      Top = 0
      Hint = 'Page Setup'
      Caption = 'btnPageSetup'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object Separator2: TToolButton
      Left = 228
      Top = 0
      Width = 8
      Caption = 'Separator2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnCollapseAll: TPCTCollapseAll
      Left = 236
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'btnCollapseAll'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object btnExpandAll: TPCTExpandAll
      Left = 280
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'btnExpandAll'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
  end
  object cxGrid: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1272
    Height = 939
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvCauses: TcxGridDBTableView
      OnDblClick = gvCausesDblClick
      OnKeyUp = gvCausesKeyUp
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmErrors.dsErrorCauseView
      DataController.KeyFieldNames = 'CauseID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$0,0;(-$0,0)'
          Kind = skSum
          Position = spFooter
          Column = gvCausesTotCost
        end
        item
          Format = '$0,0;(-$0,0)'
          Kind = skAverage
          Position = spFooter
          Column = gvCausesAvgCost
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvCausesSolutionCount
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvCausesSubDeptDesc
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvCausesErrorCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$0,0;(-$0,0)'
          Kind = skSum
          Column = gvCausesTotCost
        end
        item
          Format = '$0,0;(-$0,0)'
          Kind = skAverage
          Column = gvCausesAvgCost
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvCausesSolutionCount
        end
        item
          Format = ',0'
          Kind = skCount
          Column = gvCausesSubDeptDesc
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvCausesErrorCount
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.OnAfterSummary = gvCausesDataControllerSummaryAfterSummary
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterAutoHeight = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmErrors.styOddRow
      OnCustomDrawColumnHeader = gvCausesCustomDrawColumnHeader
      object gvCausesCauseID: TcxGridDBColumn
        Caption = 'Cause ID'
        DataBinding.FieldName = 'CauseID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 51
      end
      object gvCausesEntryDate: TcxGridDBColumn
        Caption = 'Date Created'
        DataBinding.FieldName = 'EntryDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCausesDeptDesc: TcxGridDBColumn
        Caption = 'Main Department '
        DataBinding.FieldName = 'DeptDesc'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCausesSubDeptDesc: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDeptDesc'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCausesCauseTitle: TcxGridDBColumn
        Caption = 'Common Cause Title'
        DataBinding.FieldName = 'CauseTitle'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvCausesCauseDef: TcxGridDBColumn
        Caption = 'Common Cause Definition'
        DataBinding.FieldName = 'CauseDef'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 500
      end
      object gvCausesErrorCount: TcxGridDBColumn
        Caption = '# Errors'
        DataBinding.FieldName = 'ErrorCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCausesTotCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCausesAvgCost: TcxGridDBColumn
        Caption = 'Average Cost'
        DataBinding.FieldName = 'AvgCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCausesSolutionCount: TcxGridDBColumn
        Caption = '# Solutions'
        DataBinding.FieldName = 'SolutionCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCausesSubDeptID: TcxGridDBColumn
        DataBinding.FieldName = 'SubDeptID'
        DataBinding.IsNullValueType = True
        Visible = False
        VisibleForCustomization = False
      end
      object gvCausesDeptID: TcxGridDBColumn
        DataBinding.FieldName = 'DeptID'
        DataBinding.IsNullValueType = True
        Visible = False
        VisibleForCustomization = False
      end
    end
    object Level1: TcxGridLevel
      GridView = gvCauses
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 426
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 456
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 742
    Top = 0
  end
  object PCTSecurePrinter: TdxComponentPrinter
    CurrentLink = PCTSecurePrinterLink1
    Version = 0
    Left = 487
    Top = 6
    PixelsPerInch = 96
    object PCTSecurePrinterLink1: TdxGridReportLink
      Component = cxGrid
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 39910.544685462960000000
      ReportTitle.Text = 'List of Common Causes'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = cxGrid
    PopupMenus = <>
    Left = 613
    Top = 4
  end
end
