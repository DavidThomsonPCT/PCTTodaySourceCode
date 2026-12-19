inherited frmErrorPolicies: TfrmErrorPolicies
  Left = 2048
  Top = 223
  Caption = 'Corrective Actions'
  ClientHeight = 477
  ClientWidth = 1261
  TransparentColorValue = clBtnFace
  ExplicitWidth = 1279
  ExplicitHeight = 517
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 458
    Width = 1261
    ExplicitTop = 458
    ExplicitWidth = 1261
  end
  object tlbrButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1261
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
    object btnHelp: TToolButton
      Left = 299
      Top = 0
      Caption = 'btnHelp'
      ImageIndex = 22
      OnClick = btnHelpClick
    end
  end
  object cxGrid: TcxGrid [2]
    Left = 0
    Top = 38
    Width = 1261
    Height = 420
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvPolicy: TcxGridDBTableView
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
      OnEditing = gvPolicyEditing
      DataController.DataSource = dmErrors.dsErrorPolicy
      DataController.KeyFieldNames = 'PolicyID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmErrors.styOddRow
      OnCustomDrawColumnHeader = gvPolicyCustomDrawColumnHeader
      object gvPolicyPolicyID: TcxGridDBColumn
        Caption = 'Policy #'
        DataBinding.FieldName = 'PolicyID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 32
      end
      object gvPolicyDeptID: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'DeptID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'DeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsDEErrorDepartment
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvPolicySubDeptID: TcxGridDBColumn
        Caption = 'Sub-Department'
        DataBinding.FieldName = 'SubDeptID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SubDeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsDESubDept
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 117
      end
      object gvPolicyTitle: TcxGridDBColumn
        DataBinding.FieldName = 'Title'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 173
      end
      object gvPolicyDefinition: TcxGridDBColumn
        DataBinding.FieldName = 'Definition'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ScrollBars = ssBoth
        HeaderAlignmentHorz = taCenter
        Width = 551
      end
      object gvPolicyLinkToFile: TcxGridDBColumn
        Caption = 'Policy Documents'
        DataBinding.FieldName = 'LinkToFile'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object gvPolicyDateImplemented: TcxGridDBColumn
        Caption = 'Date Implemented'
        DataBinding.FieldName = 'DateImplemented'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvPolicyDateSuspended: TcxGridDBColumn
        Caption = 'Date Suspended'
        DataBinding.FieldName = 'DateSuspended'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvPolicyDateCreated: TcxGridDBColumn
        Caption = 'Date Created'
        DataBinding.FieldName = 'DateCreated'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvPolicyCreatedBy: TcxGridDBColumn
        Caption = 'Created By'
        DataBinding.FieldName = 'CreatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object Level1: TcxGridLevel
      GridView = gvPolicy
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
      ReportDocument.CreationDate = 43515.575103078710000000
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
