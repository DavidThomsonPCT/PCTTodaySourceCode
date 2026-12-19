inherited frmActiveSales: TfrmActiveSales
  Left = 450
  Top = 82
  Caption = 'Active Sales Report'
  ClientHeight = 931
  ClientWidth = 1230
  StyleElements = [seFont, seClient, seBorder]
  ExplicitTop = -113
  ExplicitWidth = 1248
  ExplicitHeight = 972
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 912
    Width = 1230
    ExplicitTop = 912
    ExplicitWidth = 1230
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1230
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    GradientEndColor = clBtnFace
    Images = dmActiveSales.imgList
    ParentColor = False
    TabOrder = 1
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
      GridLink = grdActiveSales
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdActiveSales
    end
    object ToolButton3: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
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
    object ToolButton4: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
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
      GridLink = grdActiveSales
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdActiveSales
    end
    object ToolButton2: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 319
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 15
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 360
      Top = 0
      Caption = 'btnDateRange'
      ImageIndex = 10
      OnClick = btnDateRangeClick
    end
    object lblDateRange: TcxLabel
      Left = 401
      Top = 10
      Caption = '  Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 0
    end
  end
  object grdActiveSales: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1230
    Height = 873
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    object gvActiveSales: TcxGridDBTableView
      OnDblClick = gvActiveSalesDblClick
      DataController.DataSource = dmActiveSales.dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ctjobid'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveSalesNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveSalesLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveSalesbidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveSalesSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveSalesFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_SIZE'
          Column = gvActiveSalesLF_SIZE
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_Size_Final'
          Column = gvActiveSalesLF_Size_Final
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvActiveSalesJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvActiveSalesNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvActiveSalesLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvActiveSalesbidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvActiveSalesSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvActiveSalesFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_SIZE'
          Column = gvActiveSalesLF_SIZE
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = gvActiveSalesLF_Size_Final
        end
        item
          Format = ',0'
          Kind = skCount
          Column = gvActiveSalesJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmActiveSales.styOddRow
      OnCustomDrawColumnHeader = gvActiveSalesCustomDrawColumnHeader
      object gvActiveSalesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object gvActiveSalesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object gvActiveSalesTotalTimeOnJob: TcxGridDBColumn
        Caption = 'Time on Job (Design Eng)'
        DataBinding.FieldName = 'TotalTimeOnJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvActiveSalesTotalTimeOnJobEng: TcxGridDBColumn
        Caption = 'Time on Job (Sales Eng)'
        DataBinding.FieldName = 'TotalTimeOnJobEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvActiveSalesSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object gvActiveSalesBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvActiveSalesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveSalesBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveSalesOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveSalesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveSalesstreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvActiveSalesstreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvActiveSalesJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveSalesSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 60
      end
      object gvActiveSalesDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvActiveSalesteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object gvActiveSalesbidsubmitted: TcxGridDBColumn
        Tag = 1
        Caption = 'Bid Date'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object gvActiveSalesbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object gvActiveSalesLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object gvActiveSalesNumber_Of_Units: TcxGridDBColumn
        Caption = '# Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object gvActiveSalesbidlogtype: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'bidlogtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvActiveSalesctJobID: TcxGridDBColumn
        DataBinding.FieldName = 'ctJobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvActiveSalesbidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesbidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'bidresult'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesawardedto: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'awardedto'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesawardreason: TcxGridDBColumn
        Caption = 'Lost Bid Comments'
        DataBinding.FieldName = 'awardreason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvActiveSalesDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvActiveSalesFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesLF_Size_Final: TcxGridDBColumn
        Caption = 'Final LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveSalesJobStage: TcxGridDBColumn
        Caption = 'Job Stage'
        DataBinding.FieldName = 'JobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object grdActiveSalesLevel1: TcxGridLevel
      GridView = gvActiveSales
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 590
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 634
  end
  inherited tmrCheckUpdate: TTimer
    Left = 544
    Top = 4
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdActiveSales
    PopupMenus = <>
    Left = 742
    Top = 2
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 808
    Top = 3
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdActiveSales
      DateFormat = 1
      PrinterPage.CenterOnPageH = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed][Page #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Active Sales Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Bid Report'
      ReportDocument.CreationDate = 45427.643847685180000000
      ReportTitle.Font.Charset = ANSI_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -19
      ReportTitle.Font.Name = 'Tahoma'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 880
    Top = 2
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 990
    Top = 8
  end
end
