inherited frmProcessSteps: TfrmProcessSteps
  Left = 1363
  Top = 94
  Caption = 'Process Steps'
  ClientHeight = 730
  ClientWidth = 497
  TransparentColorValue = clBtnFace
  ExplicitWidth = 515
  ExplicitHeight = 771
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 711
    Width = 497
    ExplicitTop = 711
    ExplicitWidth = 497
  end
  object tlbrButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 497
    Height = 38
    ButtonHeight = 38
    ButtonWidth = 39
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
      Left = 39
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'btnReset'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object Separator1: TToolButton
      Left = 78
      Top = 0
      Width = 13
      Caption = 'Separator1'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnPrint: TPCTPrint
      Left = 91
      Top = 0
      Hint = 'Print'
      Caption = 'btnPrint'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object btnPrintPreview: TPCTPrintPreview
      Left = 130
      Top = 0
      Hint = 'Print Preview'
      Caption = 'btnPrintPreview'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object btnPageSetup: TPCTPageSetup
      Left = 169
      Top = 0
      Hint = 'Page Setup'
      Caption = 'btnPageSetup'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object Separator2: TToolButton
      Left = 208
      Top = 0
      Width = 13
      Caption = 'Separator2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnCollapseAll: TPCTCollapseAll
      Left = 221
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'btnCollapseAll'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object btnExpandAll: TPCTExpandAll
      Left = 260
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
    Top = 38
    Width = 497
    Height = 673
    Align = alClient
    TabOrder = 2
    object gvProcessSteps: TcxGridDBTableView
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
      OnEditing = gvProcessStepsEditing
      DataController.DataSource = dmErrors.dsErrorPolicy
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmErrors.styOddRow
      OnCustomDrawColumnHeader = gvProcessStepsCustomDrawColumnHeader
      object gvProcessStepsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 30
      end
      object gvProcessStepsMainDept: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'MainDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvProcessStepsSubDept: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvProcessStepsProcessStep: TcxGridDBColumn
        Caption = 'Process Step'
        DataBinding.FieldName = 'ProcessStep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object Level1: TcxGridLevel
      GridView = gvProcessSteps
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
    Left = 596
    Top = 6
  end
  object PCTSecurePrinter: TdxComponentPrinter
    CurrentLink = PCTSecurePrinterLink1
    Version = 0
    Left = 487
    Top = 6
    PixelsPerInch = 96
    object PCTSecurePrinterLink1: TdxGridReportLink
      Active = True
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
      ReportDocument.CreationDate = 44119.343823310180000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = cxGrid
    PopupMenus = <>
    Left = 519
    Top = 6
  end
end
