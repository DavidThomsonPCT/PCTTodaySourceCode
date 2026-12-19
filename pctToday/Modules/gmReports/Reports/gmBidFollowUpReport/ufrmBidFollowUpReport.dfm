inherited frmBidFollowUpReport: TfrmBidFollowUpReport
  Left = 2096
  Top = 286
  Caption = 'Bid Follow Up Report'
  ClientHeight = 963
  ClientWidth = 1496
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1514
  ExplicitHeight = 1004
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 944
    Width = 1496
    ExplicitTop = 944
    ExplicitWidth = 1496
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1496
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1496
    ClientRectTop = 24
  end
  object grdBidFollowup: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1496
    Height = 879
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvBidFollowup: TcxGridDBTableView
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
      DataController.DataSource = dmBidFollowUpReport.dsBidFollowUp
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvBidFollowupSales_Initial
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvBidFollowupDaysFromLastFollowUp
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBidFollowupbidamount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvBidFollowupLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBidFollowupSales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvBidFollowupLF_SIZE
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvBidFollowupSchDaysBetweenFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvBidFollowupDaysCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvBidFollowupBetweenCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvBidFollowupSales_Initial
        end
        item
          Format = '$,0;($,0)   '
          Kind = skSum
          Column = tvBidFollowupbidamount
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvBidFollowupLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvBidFollowupSales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvBidFollowupLF_SIZE
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvBidFollowupDaysFromLastFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvBidFollowupSchDaysBetweenFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvBidFollowupDaysCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvBidFollowupBetweenCount
        end>
      DataController.Summary.OnAfterSummary = tvBidFollowupDataControllerSummaryAfterSummary
      DataController.OnCompare = gvLastWeekDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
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
      Styles.ContentOdd = dmBidFollowUpReport.styOddRow
      OnCustomDrawColumnHeader = gvLastWeekCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvLastWeekCustomDrawGroupCell
      object tvBidFollowupStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'CabinetJobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidFollowupJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidFollowupJobNumPart: TcxGridDBColumn
        Caption = 'Job/Part'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBidFollowupJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBidFollowupPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvBidFollowupContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidFollowupJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidFollowupAccountManager: TcxGridDBColumn
        Caption = 'Account Manger'
        DataBinding.FieldName = 'AccountManger'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidFollowupSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 51
      end
      object tvBidFollowupdepartment: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidFollowupdatelogged: TcxGridDBColumn
        Caption = 'Date Logged'
        DataBinding.FieldName = 'datelogged'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBidFollowupuserlogged: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'userlogged'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBidFollowupContact: TcxGridDBColumn
        DataBinding.FieldName = 'Contact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBidFollowupwhy: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'why'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 349
      end
      object tvBidFollowupActionTaken: TcxGridDBColumn
        Caption = 'Contact Method'
        DataBinding.FieldName = 'ActionTaken'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvBidFollowupbidsubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBidFollowupbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvBidFollowupLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBidFollowupApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidFollowupSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvBidFollowupLF_SIZE: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvBidFollowupDaysFromLastFollowUp: TcxGridDBColumn
        Caption = 'Days From Last FollowUp'
        DataBinding.FieldName = 'DaysFromLastFollowUp'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBidFollowupDaysCount: TcxGridDBColumn
        Caption = 'Days Count'
        DataBinding.FieldName = 'DaysCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvBidFollowupchangeto: TcxGridDBColumn
        Caption = 'Change To'
        DataBinding.FieldName = 'changeto'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBidFollowupSchDaysBetweenFollowUp: TcxGridDBColumn
        Caption = 'Sch Days Between FollowUp'
        DataBinding.FieldName = 'SchDaysBetweenFollowUp'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBidFollowupBetweenCount: TcxGridDBColumn
        Caption = 'Between Count'
        DataBinding.FieldName = 'BetweenCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvBidFollowupFollowUpSource: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'FollowUpSource'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidFollowupProductType: TcxGridDBColumn
        Caption = 'Product Type'
        DataBinding.FieldName = 'ProductType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvBidFollowup: TcxGridLevel
      GridView = tvBidFollowup
    end
  end
  object Panel1: TPanel [3]
    Left = 0
    Top = 0
    Width = 1496
    Height = 41
    Align = alTop
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 391
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmBidFollowUpReport.imgList
      ParentColor = False
      TabOrder = 0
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
        GridLink = grdBidFollowup
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = PCTResetGrid1Click
        GridLink = grdBidFollowup
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton4: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBidFollowup
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBidFollowup
      end
      object ToolButton3: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnDateRange'
        Enabled = False
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
      object ToolButton5: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object ToolButton6: TToolButton
        Left = 352
        Top = 0
        Caption = 'ToolButton6'
        ImageIndex = 15
        OnClick = ToolButton6Click
      end
    end
    object lblDateRange: TcxLabel
      Left = 497
      Top = 1
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorY = 10
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 318
    Top = 228
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 318
    Top = 286
  end
  inherited tmrCheckUpdate: TTimer
    Left = 318
    Top = 180
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 311
    Top = 386
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdBidFollowup
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed][Page #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Bid Follow Up Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45126.591146990740000000
      ReportTitle.Font.Charset = DEFAULT_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -16
      ReportTitle.Font.Name = 'Times New Roman'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdBidFollowup
    PopupMenus = <>
    Left = 314
    Top = 331
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 416
    Top = 264
  end
  object SaveDialog1: TSaveDialog
    Left = 128
    Top = 288
  end
end
