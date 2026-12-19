object frmContractorCheck: TfrmContractorCheck
  Left = 208
  Top = 74
  Caption = 'Search Results'
  ClientHeight = 603
  ClientWidth = 597
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grdContractorCheck: TcxGrid
    Left = 0
    Top = 47
    Width = 597
    Height = 556
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    object grdContractorCheckDBTableView1: TcxGridDBTableView
      OnMouseUp = grdContractorCheckDBTableView1MouseUp
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmLeads.dsExtraQry
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = grdContractorCheckDBTableView1Contractor
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OnCustomDrawFooterCell = grdContractorCheckDBTableView1ContractorCustomDrawFooterCell
      object grdContractorCheckDBTableView1Contractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        GroupIndex = 0
        Options.Editing = False
        Width = 170
        OnCustomDrawFooterCell = grdContractorCheckDBTableView1ContractorCustomDrawFooterCell
      end
      object grdContractorCheckDBTableView1Job_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        Options.Editing = False
        Width = 126
      end
      object grdContractorCheckDBTableView1JobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Options.Editing = False
        Width = 99
      end
      object grdContractorCheckDBTableView1Sales_Initial: TcxGridDBColumn
        Caption = 'Sold By'
        DataBinding.FieldName = 'Sales_Initial'
        Options.Editing = False
        Width = 61
      end
      object grdContractorCheckDBTableView1Approved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        Options.Editing = False
        Width = 100
      end
    end
    object grdContractorCheckLevel1: TcxGridLevel
      GridView = grdContractorCheckDBTableView1
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 597
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmLeads.imgLstNavButtons
    TabOrder = 1
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnRefreshGrid: TToolButton
      Left = 9
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'Refresh Grid'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRefreshGridClick
    end
    object ToolButton4: TToolButton
      Left = 48
      Top = 0
      Width = 36
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPrintGrid: TToolButton
      Left = 84
      Top = 0
      Hint = 'Print Grid'
      Caption = 'Print Grid'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPrintGridClick
    end
    object btnPrintPreview: TToolButton
      Left = 123
      Top = 0
      Hint = 'Print Preview'
      Caption = 'Print Preview'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPrintPreviewClick
    end
    object btnPageSetup: TToolButton
      Left = 162
      Top = 0
      Hint = 'Page Setup'
      Caption = 'Page Setup'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPageSetupClick
    end
    object ToolButton9: TToolButton
      Left = 201
      Top = 0
      Width = 36
      Caption = 'ToolButton9'
      ImageIndex = 6
      Style = tbsSeparator
    end
    object btnCollapseGrid: TToolButton
      Left = 237
      Top = 0
      Hint = 'Collapse All'
      Caption = 'Collapse All'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCollapseGridClick
    end
    object btnExpandGrid: TToolButton
      Left = 276
      Top = 0
      Hint = 'Expand All'
      Caption = 'Expand All'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExpandGridClick
    end
    object ToolButton1: TToolButton
      Left = 315
      Top = 0
      Width = 214
      Caption = 'ToolButton1'
      ImageIndex = 7
      Style = tbsSeparator
    end
    object btnConfigureReport: TToolButton
      Left = 529
      Top = 0
      Hint = 'Configure Report'
      Caption = 'Configure Report'
      Enabled = False
      ImageIndex = 6
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnConfigureReportClick
    end
  end
  object JvPopupMenu1: TJvPopupMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 168
    Top = 304
    object ExpandGrid1: TMenuItem
      Caption = 'Expand Grid'
      OnClick = ExpandGrid1Click
    end
    object CollapseGrid1: TMenuItem
      Caption = 'Collapse Grid'
      OnClick = CollapseGrid1Click
    end
    object Refresh1: TMenuItem
      Caption = 'Refresh'
      OnClick = Refresh1Click
    end
    object ChangeName1: TMenuItem
      Caption = 'Change Name'
      OnClick = ChangeName1Click
    end
    object AddtoContractorTable1: TMenuItem
      Caption = 'Add to Contractor Table'
      OnClick = AddtoContractorTable1Click
    end
    object Exit1: TMenuItem
      Caption = 'Exit'
      OnClick = Exit1Click
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 200
    Top = 303
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdContractorCheck
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 400
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 300
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44082.480850393520000000
      OptionsView.FilterBar = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
