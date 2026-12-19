object frmVendorSpending: TfrmVendorSpending
  Left = 0
  Top = 0
  Caption = 'Vendor Spending'
  ClientHeight = 676
  ClientWidth = 568
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 568
    Height = 44
    Align = alTop
    TabOrder = 0
    ExplicitLeft = -22
    ExplicitWidth = 1048
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 305
      Height = 42
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmVendor.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOAmount
      end
      object btnReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOAmount
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOAmount
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOAmount
      end
      object ToolButton2: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 180
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 219
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintSetup: TPCTPageSetup
        Left = 258
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Print Setup'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton5: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 8
        Style = tbsSeparator
      end
    end
  end
  object pnlGrid: TPanel
    Left = 0
    Top = 44
    Width = 568
    Height = 632
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 32
    ExplicitTop = 56
    ExplicitWidth = 937
    ExplicitHeight = 441
    object grdPOAmount: TcxGrid
      Left = 1
      Top = 1
      Width = 570
      Height = 631
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 16
      ExplicitTop = 8
      ExplicitWidth = 993
      ExplicitHeight = 457
      object tvPOAmount: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsPOAmount
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvPOAmountPOAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvPOAmountPOAmount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmVendor.styOddRow
        object tvPOAmountVendorID: TcxGridDBColumn
          DataBinding.FieldName = 'VendorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvPOAmountCompanyName: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'CompanyName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvPOAmountProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvPOAmountProductInstall: TcxGridDBColumn
          Caption = 'Product / Install'
          DataBinding.FieldName = 'ProductInstall'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 71
        end
        object tvPOAmountPOAmount: TcxGridDBColumn
          Caption = 'PO Amount'
          DataBinding.FieldName = 'POAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvPOAmountDate_Issued: TcxGridDBColumn
          Caption = 'PO Created'
          DataBinding.FieldName = 'Date_Issued'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvPOAmountApprovedDate: TcxGridDBColumn
          Caption = 'PO Approved'
          DataBinding.FieldName = 'ApprovedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
      end
      object lvPOAmount: TcxGridLevel
        GridView = tvPOAmount
      end
    end
  end
  object qryPOAmount: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' PO.VendorID'#13#10#9',V.CompanyName'#13#10#9',PO.ProductLine'#13#10#9',CAS' +
      'E WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Install'#39' ELSE '#39'Product'#39' ' +
      'END AS ProductInstall'#13#10#9',Amount AS POAmount'#13#10#9',PO.ApprovedDate'#13#10 +
      #9',PO.Date_Issued'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Vendo' +
      'r V ON V.VendorID = PO.VendorID'#13#10'WHERE PO.VendorID IS NOT NULL'#13#10
    Parameters = <>
    Left = 184
    Top = 148
  end
  object dsPOAmount: TDataSource
    DataSet = qryPOAmount
    Left = 184
    Top = 204
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdPOAmount
    PopupMenus = <>
    Left = 224
    Top = 348
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 296
    Top = 212
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPOAmount
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Vendor Spending')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45239.641270590280000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
