inherited frmFloorFollowUpReport: TfrmFloorFollowUpReport
  Left = 2096
  Top = 286
  Caption = 'Floor Follow Up Report'
  ClientHeight = 797
  ClientWidth = 1134
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 778
    Width = 1134
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1134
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
    ClientRectRight = 1134
    ClientRectTop = 24
  end
  object grdFloorFollowUp: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1134
    Height = 713
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvFloorFollowUp: TcxGridDBTableView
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
      DataController.DataSource = dsFollowUps
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvFloorFollowUpSales_Initial
        end
        item
          Kind = skAverage
          Position = spFooter
          Column = tvFloorFollowUpDaysIdle
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFloorFollowUpbidamount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvFloorFollowUpLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFloorFollowUpSales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvFloorFollowUpLF_SIZE
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFloorFollowUpBidSent_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFloorFollowUpSold_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFloorFollowUpFinalized_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFloorFollowUpSales_Initial
        end
        item
          Format = '$,0;($,0)   '
          Kind = skSum
          Column = tvFloorFollowUpbidamount
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvFloorFollowUpLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFloorFollowUpSales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvFloorFollowUpLF_SIZE
        end
        item
          Kind = skAverage
          Column = tvFloorFollowUpDaysIdle
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFloorFollowUpBidSent_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFloorFollowUpSold_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFloorFollowUpFinalized_Amount
        end>
      DataController.OnCompare = gvLastWeekDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.Grouping = dtgByDate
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
      Styles.ContentOdd = dmFloorFollowUpReport.styOddRow
      OnCustomDrawColumnHeader = gvLastWeekCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvLastWeekCustomDrawGroupCell
      object tvFloorFollowUpProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFloorFollowUpProductLineStylesGetContentStyle
        Width = 75
      end
      object tvFloorFollowUpJobID: TcxGridDBColumn
        Caption = 'Job/Part'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFloorFollowUpJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFloorFollowUpPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvFloorFollowUpContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFloorFollowUpJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFloorFollowUpDescription: TcxGridDBColumn
        Caption = 'Counter/Floor Job Description'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvFloorFollowUpAccountManager: TcxGridDBColumn
        Caption = 'Account Manger'
        DataBinding.FieldName = 'AccountManger'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFloorFollowUpSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFloorFollowUpAppSalesRep: TcxGridDBColumn
        Caption = 'CF. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFloorFollowUpdepartment: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFloorFollowUpdatelogged: TcxGridDBColumn
        Caption = 'Date Logged'
        DataBinding.FieldName = 'datelogged'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFloorFollowUpuserlogged: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'userlogged'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFloorFollowUpContact: TcxGridDBColumn
        DataBinding.FieldName = 'Contact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFloorFollowUpwhy: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'why'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 349
      end
      object tvFloorFollowUpDaysIdle: TcxGridDBColumn
        Caption = 'Days Idle'
        DataBinding.FieldName = 'DaysIdle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFloorFollowUpActionTaken: TcxGridDBColumn
        Caption = 'Action Taken'
        DataBinding.FieldName = 'ActionTaken'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ActionTaken'
          end>
        Properties.ListSource = dmFloorFollowUpReport.dsLookup
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvFloorFollowUpbidsubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFloorFollowUpbidamount: TcxGridDBColumn
        Caption = 'Cab. Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvFloorFollowUpLFbid: TcxGridDBColumn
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
      object tvFloorFollowUpApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFloorFollowUpSales_Amount: TcxGridDBColumn
        Caption = 'Cab. Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvFloorFollowUpLF_SIZE: TcxGridDBColumn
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
      object tvFloorFollowUpchangeto: TcxGridDBColumn
        Caption = 'Change To'
        DataBinding.FieldName = 'changeto'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFloorFollowUpBidSent_Amount: TcxGridDBColumn
        Caption = 'Product Bid Amount'
        DataBinding.FieldName = 'BidSent_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFloorFollowUpSold_Amount: TcxGridDBColumn
        Caption = 'Product Sold Amount'
        DataBinding.FieldName = 'Sold_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFloorFollowUpFinalized_Amount: TcxGridDBColumn
        Caption = 'Product Finalized Amount'
        DataBinding.FieldName = 'Finalized_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvFloorFollowUp: TcxGridLevel
      GridView = tvFloorFollowUp
    end
  end
  object Panel1: TPanel [3]
    Left = 0
    Top = 0
    Width = 1134
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 360
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmFloorFollowUpReport.imgList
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
        GridLink = grdFloorFollowUp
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
        GridLink = grdFloorFollowUp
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
        GridLink = grdFloorFollowUp
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFloorFollowUp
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
    end
    object lblDateRange: TcxLabel
      Left = 361
      Top = 1
      Align = alLeft
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorY = 21
    end
    object Panel2: TPanel
      Left = 883
      Top = 1
      Width = 250
      Height = 39
      Align = alRight
      Caption = 'Countertop/Flooring'
      Color = 33603839
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 2
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 630
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 662
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 598
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 68
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 847
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdFloorFollowUp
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
      ReportDocument.CreationDate = 44972.556446967600000000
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
    Grid = grdFloorFollowUp
    PopupMenus = <>
    Left = 754
    Top = 3
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 64
    Top = 208
  end
  object qryFollowUps: TADODataSet
    Connection = dmFloorFollowUpReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME   = :EndDate'#13#10#13#10'SELECT CL.ID'#13#10#9',CL.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.' +
      'Part'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Sales_Initial'#13#10#9',CL.d' +
      'atelogged'#13#10#9',CL.userlogged'#13#10#9',CL.Contact'#13#10#9',CL.why'#13#10#9',CL.changet' +
      'o'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL.LFbid'#13#10#9',JD.Approv' +
      'ed_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.LF_SIZE'#13#10#9',CL.fielda'#13#10#9',JD.Dep' +
      'artment'#13#10#9',DATEDIFF(DAY, CL.datelogged, GETDATE()) AS DaysIdle'#13#10 +
      #9',CL.ActionTaken'#13#10#9',CL.FollowUpSource'#13#10#9',TJ.Description'#13#10#9',TJ.Sa' +
      'lesRep AS ProductSalesRep'#13#10#9',AM.UserID AS AccountManger'#13#10#9','#39'Tile' +
      #39' AS ProductLine'#13#10#9',TJ.BidSent_Amount'#13#10#9',TJ.Sold_Amount'#13#10#9',TJ.Fi' +
      'nalized_Amount'#13#10'FROM dbo.ChangeLog CL'#13#10#9'INNER JOIN PCJobData JD ' +
      'ON JD.ID = CL.JobID_New'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jo' +
      'bnum = CL.JobID_New'#13#10#9'INNER JOIN Tile_Jobs TJ ON TJ.JobID = CL.J' +
      'obID_New'#13#10#9'LEFT OUTER JOIN dbo.AccountManagers AS AM ON AM.ID = ' +
      'TJ.AccountManagerID'#13#10'WHERE (CL.FollowUpSource = '#39'CF'#39')'#13#10#9'AND (JD.' +
      'JobNum NOT LIKE '#39'1000%'#39')'#13#10#9'AND (CL.datelogged >= '#39'1/1/2009'#39')'#13#10#9'A' +
      'ND (JD.JobNum NOT LIKE '#39'999%'#39')'#13#10#9'AND datelogged BETWEEN @STARTDA' +
      'TE AND @ENDDATE'#13#10'UNION ALL'#13#10'SELECT CL.ID'#13#10#9',CL.JobID'#13#10#9',JD.JobNu' +
      'm'#13#10#9',JD.Part'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Sales_Initial' +
      #13#10#9',CL.datelogged'#13#10#9',CL.userlogged'#13#10#9',CL.Contact'#13#10#9',CL.why'#13#10#9',CL' +
      '.changeto'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL.LFbid'#13#10#9',J' +
      'D.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.LF_SIZE'#13#10#9',CL.fielda'#13#10 +
      #9',JD.Department'#13#10#9',DATEDIFF(DAY, CL.datelogged, GETDATE()) AS Da' +
      'ysIdle'#13#10#9',CL.ActionTaken'#13#10#9',CL.FollowUpSource'#13#10#9',WJ.Description'#13 +
      #10#9',WJ.SalesRep AS ProductSalesRep'#13#10#9',AM.UserID AS AccountManger'#13 +
      #10#9','#39'Wood'#39' AS ProductLine'#13#10#9',WJ.BidSent_Amount'#13#10#9',WJ.Sold_Amount'#13 +
      #10#9',WJ.Finalized_Amount'#13#10'FROM dbo.ChangeLog CL'#13#10#9'INNER JOIN PCJob' +
      'Data JD ON JD.ID = CL.JobID_New'#13#10#9'INNER JOIN customteamlog CTL O' +
      'N CTL.jobnum = CL.JobID_New'#13#10#9'INNER JOIN Wood_Jobs WJ ON WJ.JobI' +
      'D = CL.JobID_New'#13#10#9'LEFT OUTER JOIN dbo.AccountManagers AS AM ON ' +
      'AM.ID = WJ.AccountManagerID'#13#10'WHERE (CL.FollowUpSource = '#39'CF'#39')'#13#10#9 +
      'AND (JD.JobNum NOT LIKE '#39'1000%'#39')'#13#10#9'AND (CL.datelogged >= '#39'1/1/20' +
      '09'#39')'#13#10#9'AND (JD.JobNum NOT LIKE '#39'999%'#39')'#13#10#9'AND datelogged BETWEEN ' +
      '@STARTDATE AND @ENDDATE'#13#10'UNION ALL'#13#10'SELECT CL.ID'#13#10#9',CL.JobID'#13#10#9',' +
      'JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Sales' +
      '_Initial'#13#10#9',CL.datelogged'#13#10#9',CL.userlogged'#13#10#9',CL.Contact'#13#10#9',CL.w' +
      'hy'#13#10#9',CL.changeto'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL.LF' +
      'bid'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.LF_SIZE'#13#10#9',CL.' +
      'fielda'#13#10#9',JD.Department'#13#10#9',DATEDIFF(DAY, CL.datelogged, GETDATE(' +
      ')) AS DaysIdle'#13#10#9',CL.ActionTaken'#13#10#9',CL.FollowUpSource'#13#10#9',CJ.Desc' +
      'ription'#13#10#9',CJ.SalesRep AS ProductSalesRep'#13#10#9',AM.UserID AS Accoun' +
      'tManger'#13#10#9','#39'Carpet'#39' AS ProductLine'#13#10#9',CJ.BidSent_Amount'#13#10#9',CJ.So' +
      'ld_Amount'#13#10#9',CJ.Finalized_Amount'#13#10'FROM dbo.ChangeLog CL'#13#10#9'INNER ' +
      'JOIN PCJobData JD ON JD.ID = CL.JobID_New'#13#10#9'INNER JOIN customtea' +
      'mlog CTL ON CTL.jobnum = CL.JobID_New'#13#10#9'INNER JOIN Carpet_Jobs C' +
      'J ON CJ.JobID = CL.JobID_New'#13#10#9'LEFT OUTER JOIN dbo.AccountManage' +
      'rs AS AM ON AM.ID = CJ.AccountManagerID'#13#10'WHERE (CL.FollowUpSourc' +
      'e = '#39'CF'#39')'#13#10#9'AND (JD.JobNum NOT LIKE '#39'1000%'#39')'#13#10#9'AND (CL.datelogge' +
      'd >= '#39'1/1/2009'#39')'#13#10#9'AND (JD.JobNum NOT LIKE '#39'999%'#39')'#13#10#9'AND datelog' +
      'ged BETWEEN @STARTDATE AND @ENDDATE'#13#10'UNION ALL'#13#10'SELECT CL.ID'#13#10#9',' +
      'CL.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name' +
      #13#10#9',JD.Sales_Initial'#13#10#9',CL.datelogged'#13#10#9',CL.userlogged'#13#10#9',CL.Con' +
      'tact'#13#10#9',CL.why'#13#10#9',CL.changeto'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.bidamou' +
      'nt'#13#10#9',CTL.LFbid'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.LF' +
      '_SIZE'#13#10#9',CL.fielda'#13#10#9',JD.Department'#13#10#9',DATEDIFF(DAY, CL.datelogg' +
      'ed, GETDATE()) AS DaysIdle'#13#10#9',CL.ActionTaken'#13#10#9',CL.FollowUpSourc' +
      'e'#13#10#9',CJ.Description'#13#10#9',CJ.SalesRep AS ProductSalesRep'#13#10#9',AM.User' +
      'ID AS AccountManger'#13#10#9','#39'Solid Surface'#39' AS ProductLine'#13#10#9',CJ.BidS' +
      'ent_Amount'#13#10#9',CJ.Sold_Amount'#13#10#9',CJ.Finalized_Amount'#13#10'FROM dbo.Ch' +
      'angeLog CL'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = CL.JobID_New'#13#10#9'I' +
      'NNER JOIN customteamlog CTL ON CTL.jobnum = CL.JobID_New'#13#10#9'INNER' +
      ' JOIN CounterTop_Jobs CJ ON CJ.JobID = CL.JobID_New'#13#10#9'LEFT OUTER' +
      ' JOIN dbo.AccountManagers AS AM ON AM.ID = CJ.AccountManagerID'#13#10 +
      'WHERE (CL.FollowUpSource = '#39'CF'#39')'#13#10#9'AND (JD.JobNum NOT LIKE '#39'1000' +
      '%'#39')'#13#10#9'AND (CL.datelogged >= '#39'1/1/2009'#39')'#13#10#9'AND (JD.JobNum NOT LIK' +
      'E '#39'999%'#39')'#13#10#9'AND datelogged BETWEEN @STARTDATE AND @ENDDATE'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44795d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44801d
      end>
    Left = 208
    Top = 192
  end
  object dsFollowUps: TDataSource
    DataSet = qryFollowUps
    Left = 208
    Top = 240
  end
  object srProductLines: TcxStyleRepository
    Left = 96
    Top = 408
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styFloor: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styAccountManager: TcxStyle
      AssignedValues = [svColor]
      Color = 4774911
    end
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 33603839
    end
  end
end
