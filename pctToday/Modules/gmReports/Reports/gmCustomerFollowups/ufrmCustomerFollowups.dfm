inherited frmCustomerFollowups: TfrmCustomerFollowups
  Left = 1836
  Top = 236
  VertScrollBar.Color = clBtnFace
  VertScrollBar.ParentColor = False
  Caption = 'Customer Followups'
  ClientHeight = 818
  ClientWidth = 1832
  Color = clWindow
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 799
    Width = 1832
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1832
    Height = 24
    Align = alTop
    Color = clBtnFace
    ParentBackground = False
    ParentColor = False
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Day'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectRight = 1832
    ClientRectTop = 24
  end
  object grdFollowUps: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1832
    Height = 734
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 658
    ExplicitHeight = 274
    object tvFollowUps: TcxGridDBTableView
      Tag = 1
      OnDblClick = tvFollowUpsDblClick
      DataController.DataSource = dsFollowUps
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvFollowUpsContractor
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvFollowUpsDaysCount
        end
        item
          Format = 'AVG ,0'
          Kind = skAverage
          Position = spFooter
          Column = tvFollowUpsDaysFromLastFollowUp
        end
        item
          Format = 'AVG ,0'
          Kind = skAverage
          Position = spFooter
          Column = tvFollowUpsSchDaysBetweenFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvFollowUpsBetweenCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFollowUpsContractor
        end
        item
          Format = 'AVG ,0'
          Kind = skAverage
          Column = tvFollowUpsDaysFromLastFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvFollowUpsDaysCount
        end
        item
          Format = 'AVG ,0'
          Kind = skAverage
          Column = tvFollowUpsSchDaysBetweenFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvFollowUpsBetweenCount
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.OnCompare = DataControllerCompare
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
      Styles.ContentOdd = dmCustomerFollowups.styOddRow
      OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvFollowUpsCustomDrawGroupCell
      object tvFollowUpsID: TcxGridDBColumn
        Caption = 'FollowUp ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 26
      end
      object tvFollowUpsContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFollowUpsCustomer: TcxGridDBColumn
        Caption = 'Customer / NonCustomer'
        DataBinding.FieldName = 'Customer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFollowUpsContractorStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'ContractorStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvFollowUpsCurrentContractorStatus: TcxGridDBColumn
        Caption = 'Current Status'
        DataBinding.FieldName = 'CurrentContractorStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvFollowUpsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 170
      end
      object tvFollowUpsAccountManager: TcxGridDBColumn
        Caption = 'Account Manager'
        DataBinding.FieldName = 'AccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFollowUpsCurrentAccountManager: TcxGridDBColumn
        Caption = 'Current Account Manager'
        DataBinding.FieldName = 'CurrentAccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFollowUpsContractorCabSalesRep: TcxGridDBColumn
        Caption = 'Contractor Cab. Rep'
        DataBinding.FieldName = 'ContractorCabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFollowUpsCurrentContractorCabRep: TcxGridDBColumn
        Caption = 'Current Contractor Cab. Rep'
        DataBinding.FieldName = 'CurrentContractorCabRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFollowUpsEntryDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'EntryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 70
      end
      object tvFollowUpsUserName: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'UserName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFollowUpsFollowUpSource: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'FollowUpSource'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFollowUpsContact: TcxGridDBColumn
        DataBinding.FieldName = 'Contact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvFollowUpsSales_Person: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
      end
      object tvFollowUpsMethodOfContact: TcxGridDBColumn
        Caption = 'Method of Contact'
        DataBinding.FieldName = 'MethodOfContact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFollowUpsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvFollowUpsPurpose: TcxGridDBColumn
        Caption = 'Follow-up Purpose'
        DataBinding.FieldName = 'FollowUpPurpose'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFollowUpsDaysFromLastFollowUp: TcxGridDBColumn
        Caption = 'Days From Last FollowUp'
        DataBinding.FieldName = 'DaysFromLastFollowUp'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFollowUpsDaysCount: TcxGridDBColumn
        Caption = 'Days Count'
        DataBinding.FieldName = 'DaysCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvFollowUpsNextFollowUp: TcxGridDBColumn
        Caption = 'Next Follow Up Date'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFollowUpsSchDaysBetweenFollowUp: TcxGridDBColumn
        Caption = 'Sch Days Between FollowUp'
        DataBinding.FieldName = 'SchDaysBetweenFollowUp'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFollowUpsBetweenCount: TcxGridDBColumn
        Caption = 'Between Count'
        DataBinding.FieldName = 'BetweenCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvFollowUpsPriority: TcxGridDBColumn
        DataBinding.FieldName = 'Priority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFollowUpsCustomerType: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'Customer_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFollowUpsOpenClosed: TcxGridDBColumn
        Caption = 'Open / Closed'
        DataBinding.FieldName = 'OpenClosed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFollowUpsAcctStatus: TcxGridDBColumn
        Caption = 'Customer Status'
        DataBinding.FieldName = 'AcctStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFollowUpsAcctStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'AcctStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFollowUpsstatusdetail: TcxGridDBColumn
        Caption = 'Status Detail'
        DataBinding.FieldName = 'statusdetail'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFollowUpsTotal_Bid_Amount: TcxGridDBColumn
        Caption = 'Bid History'
        DataBinding.FieldName = 'Total_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFollowUpsTotal_Sales_Amount: TcxGridDBColumn
        Caption = 'Sales History'
        DataBinding.FieldName = 'Total_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFollowUpsTotal_Finalized_Sales: TcxGridDBColumn
        Caption = 'Total Finalized Sales'
        DataBinding.FieldName = 'Total_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFollowUpsBusinessType: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'BusinessType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFollowUpsCalculateStatusStage: TcxGridDBColumn
        Caption = 'Calculate Status Stage'
        DataBinding.FieldName = 'CalculateStatusStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvFollowUps: TcxGridLevel
      GridView = tvFollowUps
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1832
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 658
    object lblDateRange: TLabel
      Left = 432
      Top = 9
      Width = 104
      Height = 13
      Alignment = taCenter
      Caption = 'Start Date: 1/1/2007 '
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 409
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCustomerFollowups.imgLstButtonGlyphs
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFollowUps
      end
      object btnResetGrid: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFollowUps
      end
      object ToolButton6: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 98
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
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
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFollowUps
      end
      object btnExpandAll: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFollowUps
      end
      object ToolButton2: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 319
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 13
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton1: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 368
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportToExcelClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 804
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 688
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 765
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 612
    Top = 8
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdFollowUps
    PopupMenus = <>
    Left = 110
    Top = 242
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 112
    Top = 187
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdFollowUps
      DateFormat = 1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Contractor Followups Report'
      ReportDocument.CreationDate = 45229.368531226850000000
      ReportTitle.Font.Charset = ANSI_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -19
      ReportTitle.Font.Name = 'Tahoma'
      ReportTitle.Font.Style = [fsBold]
      ReportTitle.Mode = tmOnFirstPage
      ReportTitle.Text = 'Contractor Followups Report'
      ReportTitle.Transparent = False
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 727
    Top = 8
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 650
    Top = 8
  end
  object dsFollowUps: TDataSource
    DataSet = qryFollowUps
    Left = 256
    Top = 248
  end
  object qryFollowUps: TFDQuery
    Connection = dmCustomerFollowups.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @DATEFROM DATETIME = :DateFrom'
      'DECLARE @DATETO DATETIME = :DateTo'
      'SELECT F.ID'
      #9',F.ContractorID'
      #9',ISNULL(C.Name, F.Contractor) AS Contractor'
      #9',F.EntryDate'
      #9',F.UserName'
      #9',F.Contact'
      #9',F.Comments'
      #9',F.ActionTaken'
      #9',F.PurposeID'
      #9',F.NextFollowUp'
      #9',F.Priority'
      #9',F.FollowUpSource'
      #9',AM.UserID AS AccountManager'
      #9',F.ContractorCabSalesRep AS ContractorCabSalesRep'
      
        #9',(SELECT TOP 1 Last_Edit_Date FROM ContractorStatusStageHistory' +
        ' WHERE ExternalID = F.ContractorID AND F.EntryDate > Last_Edit_D' +
        'ate ORDER BY Last_Edit_Date DESC) AS Last_Edit_Date'
      
        #9',(SELECT TOP 1 New_Status FROM ContractorStatusStageHistory WHE' +
        'RE ExternalID = F.ContractorID AND F.EntryDate > Last_Edit_Date ' +
        'ORDER BY Last_Edit_Date DESC) AS Last_Posted_Status'
      
        #9',(SELECT TOP 1 New_Stage FROM ContractorStatusStageHistory WHER' +
        'E ExternalID = F.ContractorID AND F.EntryDate > Last_Edit_Date O' +
        'RDER BY Last_Edit_Date DESC) AS Last_Posted_Stage'
      #9',C.Sales_Person AS CurrentContractorCabRep'
      #9',C.AcctStatus'
      #9',CSD.Name AS StatusDetail'
      #9',C.Total_Bid_Amount'
      #9',C.Total_Sales_Amount'
      #9',C.Total_Finalized_Sales'
      #9',C.AcctStage'
      
        #9',ABS(DATEDIFF(dd, F.EntryDate, LF2.PreviousEntryDate)) AS DaysF' +
        'romLastFollowUp'
      
        #9',CASE WHEN DATEDIFF(dd, F.EntryDate, LF2.PreviousEntryDate) IS ' +
        'NULL THEN 0 ELSE 1 END AS DaysCount'
      
        #9',DATEDIFF(dd, F.EntryDate, F.NextFollowUp) AS SchDaysBetweenFol' +
        'lowUp'
      
        #9',CASE WHEN DATEDIFF(dd, F.EntryDate, F.NextFollowUp) IS NULL TH' +
        'EN 0 ELSE 1 END AS BetweenCount'
      #9',C.Customer_Type'
      
        #9',CASE WHEN C.ID IS NULL THEN '#39'NonCustomer'#39' ELSE '#39'Customer'#39' END ' +
        'AS Customer'
      #9',C.OpenClosedID'
      
        #9',ISNULL(OC.Status,'#39#39')+'#39' - '#39'+ISNULL(OC.Description,'#39#39') AS OpenCl' +
        'osed'
      #9',CSS.ContractorStatus AS CurrentContractorStatus'
      #9',CM.UserID AS CurrentAccountManager'
      #9',FP.Description AS FollowUpPurpose'
      #9',MOC.MethodOfContact '
      #9',(SELECT TOP 1 CASE '
      
        #9#9#9'WHEN (S.ContractorID IS NULL) AND (CHARINDEX('#39'closed'#39', OC.STA' +
        'TUS) > 0) THEN '#39'Closed Prospect'#39
      #9#9#9'WHEN (S.ContractorID IS NULL) THEN '#39'Prospect'#39
      
        #9#9#9'WHEN CHARINDEX('#39'closed'#39', OC.STATUS) > 0 THEN '#39'Closed '#39' + S.Cu' +
        'stomerStatus'
      #9#9#9'WHEN LastFinalizedDate IS NULL THEN '#39'Prospect'#39
      #9#9#9'ELSE '#39'Customer'#39
      #9#9#9'END AS ContractorStatus'
      #9'FROM ChangeLog_OpenClosedReason AS C'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT JD.ContractorID'
      #9#9#9',COUNT(*) AS JobCount'
      #9#9#9',MIN(CTL.bidsubmitted) AS FirstBidDate'
      #9#9#9',MAX(CTL.bidsubmitted) AS LastBidDate'
      #9#9#9',MIN(JD.Finalized_Sales) AS FirstFinalizedDate'
      #9#9#9',MAX(JD.Finalized_Sales) AS LastFinalizedDate'
      #9#9#9',CASE '
      #9#9#9#9'WHEN MAX(JD.Finalized_Sales) IS NULL'
      #9#9#9#9#9'THEN '#39'Prospect'#39
      #9#9#9#9'ELSE '#39'Customer'#39
      #9#9#9#9'END AS CustomerStatus'
      #9#9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON CTL.jobnum = JD.ID'
      #9#9'GROUP BY JD.ContractorID'
      #9#9') AS S ON S.ContractorID = C.ID'
      
        #9'LEFT OUTER JOIN dbo.ContractorOpenClosedReason AS OC ON OC.ID =' +
        ' C.OpenClosedID'
      #9'WHERE C.ContractorID = F.ContractorID'
      
        #9#9'AND CONVERT(VARCHAR(10),C.LoggedDate, 120) <=  CONVERT(VARCHAR' +
        '(10),F.EntryDate, 120)'
      #9'ORDER BY C.LoggedDate DESC) AS ContractorStatus'
      #9',BT.Description AS BusinessType'
      #9',BT.CalculateStatusStage'
      'FROM dbo.Leads_FollowUP AS F'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9#9',Name'
      #9#9#9',Sales_Person'
      #9#9#9',AcctStatus'
      #9#9#9',Total_Bid_Amount'
      #9#9#9',Total_Sales_Amount'
      #9#9#9',Total_Finalized_Sales'
      #9#9#9',StatusDetail'
      #9#9#9',Customer_Type'
      #9#9#9',AcctStage'
      #9#9#9',OpenClosedID'
      #9#9#9',AccountManagerID'
      #9#9#9',BusinessTypeID'
      #9#9'FROM dbo.Contractor'
      #9#9') AS C ON F.ContractorID = C.ID'
      #9'LEFT OUTER JOIN ('
      #9#9#9'SELECT LF1.ID'
      
        #9#9#9#9',LAG(UserName,1) OVER (ORDER BY ContractorID, ID) PreviousUs' +
        'erName '
      
        #9#9#9#9',LAG(LF1.EntryDate, 1) OVER (PARTITION BY LF1.ContractorID,L' +
        'F1.UserName ORDER BY LF1.ContractorID,LF1.ID) AS PreviousEntryDa' +
        'te'
      #9#9#9'FROM Leads_FollowUP LF1'
      #9#9') LF2 ON LF2.ID = F.ID'
      
        #9'LEFT OUTER JOIN dbo.ContractorStatusDetail AS CSD ON CSD.ID = C' +
        '.StatusDetail'
      
        #9'LEFT OUTER JOIN dbo.AccountManagers AS AM ON AM.ID = F.AccountM' +
        'anagerID'
      
        #9'LEFT OUTER JOIN dbo.AccountManagers AS CM ON CM.ID = C.AccountM' +
        'anagerID'
      
        #9'LEFT OUTER JOIN ContractorOpenClosedReason OC ON OC.ID = C.Open' +
        'ClosedID'
      
        #9'LEFT OUTER JOIN dbo.vContractorStatusStage AS CSS ON CSS.Contra' +
        'ctorID = C.ID'
      #9'LEFT OUTER JOIN FollowupPurpose FP ON FP.ID = F.PurposeID'
      
        #9'LEFT OUTER JOIN MethodOfContactBusiness MOC ON MOC.ID = F.Actio' +
        'nTaken'
      
        #9'LEFT OUTER JOIN dbo.BusinessType AS BT ON BT.ID = C.BusinessTyp' +
        'eID'
      'WHERE F.EntryDate BETWEEN @DATEFROM AND @DATETO'
      '')
    Left = 256
    Top = 192
    ParamData = <
      item
        Name = 'DATEFROM'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATETO'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
end
