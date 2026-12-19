inherited frmMisc: TfrmMisc
  Left = 2006
  Top = 33
  Caption = 'MISC'
  ClientHeight = 979
  ClientWidth = 1641
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1659
  ExplicitHeight = 1020
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 960
    Width = 1641
    ExplicitTop = 960
    ExplicitWidth = 1641
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 39
    Width = 1641
    Height = 921
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    object gvWorkorders: TcxGridDBTableView
      FilterBox.Visible = fvAlways
      OnEditing = gvWorkordersEditing
      DataController.DataSource = dmProdSchedule.dsMISC
      DataController.KeyFieldNames = 'wonum'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvWorkordersjobnum
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = gvWorkorderswoFinalizedAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvWorkordersjobnum
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = gvWorkorderswoFinalizedAmount
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = gvWorkordersCustomDrawColumnHeader
      object gvWorkordersjobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvWorkorderspart: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvWorkordersContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object gvWorkordersJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object gvWorkordersOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkorderspd_pctPM: TcxGridDBColumn
        Caption = 'PCT PM'
        DataBinding.FieldName = 'pd_pctPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvWorkorderswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkorderswoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvWorkorderswoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvWorkorderswocomments: TcxGridDBColumn
        Caption = 'Workorder Comments'
        DataBinding.FieldName = 'wocomments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvWorkorderswoapptdate: TcxGridDBColumn
        Caption = 'Appt Date'
        DataBinding.FieldName = 'woapptdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkorderswoFinalizedDate: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'woFinalizedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkorderswoFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'woFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkorderspd_LinkToPDF: TcxGridDBColumn
        Caption = 'Builder PO PDF'
        DataBinding.FieldName = 'pd_LinkToBuilderPO'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = gvWorkorderspd_LinkToPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkorderswoInvoiceDate: TcxGridDBColumn
        Caption = 'Invoice Date'
        DataBinding.FieldName = 'woInvoiceDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkordersPCTPO: TcxGridDBColumn
        Caption = 'Builder PO #'
        DataBinding.FieldName = 'PONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvWorkordersBuilderCost: TcxGridDBColumn
        Caption = 'Builder Cost'
        DataBinding.FieldName = 'BuilderCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.AutoSelect = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkordersInvoiceNumber: TcxGridDBColumn
        Caption = 'PCT Invoice #'
        DataBinding.FieldName = 'InvNumber'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvWorkorderswoPaymentReceived: TcxGridDBColumn
        Caption = 'Payment Received'
        DataBinding.FieldName = 'woPaymentReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvWorkorderswoPaymentReceivedGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkorderswoLinktoPDF: TcxGridDBColumn
        Caption = 'Workorder PDF'
        DataBinding.FieldName = 'woLinktoPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvWorkorderswoLinktoPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkordersStage_5_Complete_DT: TcxGridDBColumn
        Caption = 'Appt Complete'
        DataBinding.FieldName = 'woappt_completedate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkorderspd_MISC_Comments: TcxGridDBColumn
        Caption = 'MISC Comments'
        DataBinding.FieldName = 'pd_MISC_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object Level1: TcxGridLevel
      GridView = gvWorkorders
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1641
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmProdSchedule.imgList
    ParentColor = False
    TabOrder = 2
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 98
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 139
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 180
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton9: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 229
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton2: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 9
      Style = tbsSeparator
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 748
    Top = 14
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 780
    Top = 14
  end
  inherited tmrCheckUpdate: TTimer
    Left = 716
    Top = 14
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 520
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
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
        'Builders Misc Charges')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45397.615436064810000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 1216
    Top = 194
  end
end
