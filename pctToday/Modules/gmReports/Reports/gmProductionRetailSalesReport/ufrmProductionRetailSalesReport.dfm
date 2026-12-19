inherited frmProductionRetailSalesReport: TfrmProductionRetailSalesReport
  Left = 2029
  Top = 0
  Caption = 'Production Retail Sales Report'
  ClientHeight = 930
  ClientWidth = 1558
  StyleElements = [seFont, seClient, seBorder]
  ExplicitTop = -112
  ExplicitWidth = 1576
  ExplicitHeight = 971
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 911
    Width = 1558
    ExplicitTop = 911
    ExplicitWidth = 1509
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1558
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
    ExplicitWidth = 1509
    ClientRectBottom = 24
    ClientRectRight = 1558
    ClientRectTop = 24
  end
  object grdReport: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1558
    Height = 846
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = ''
    ExplicitWidth = 1509
    object tvReport: TcxGridDBTableView
      OnDblClick = tvReportDblClick
      FilterBox.Visible = fvAlways
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportpd_ApplianceUpgradeAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportpd_CabinetUpgradeAmount
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportpd_CabinetUpgradeAmount_AVG
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportFinalizedSalesAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportpd_ApplianceUpgradeAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportpd_CabinetUpgradeAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportpd_CabinetUpgradeAmount_AVG
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportFinalizedSalesAmount
        end>
      DataController.OnCompare = tvReportDataControllerCompare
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
      Styles.ContentOdd = dmProductionRetailSalesReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportpd_pctDES: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'pd_pctDES'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportpd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportpd_Plan: TcxGridDBColumn
        Caption = 'Plan'
        DataBinding.FieldName = 'pd_Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportSpecHome: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvReportOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvReportpd_JobContact: TcxGridDBColumn
        Caption = 'Customer Name'
        DataBinding.FieldName = 'pd_JobContact'
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvReportpd_CabinetUpgradeAmount_AVG: TcxGridDBColumn
        Caption = 'Cabinet Upgrade Amount   (Avg)'
        DataBinding.FieldName = 'pd_CabinetUpgradeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_CabinetUpgradeAmount: TcxGridDBColumn
        Caption = 'Cabinet Upgrade Amount  (Sum)'
        DataBinding.FieldName = 'pd_CabinetUpgradeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_ApplianceUpgradeAmount: TcxGridDBColumn
        Caption = 'Appliance Upgrade Amount'
        DataBinding.FieldName = 'pd_ApplianceUpgradeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_SelectionsAuth: TcxGridDBColumn
        Caption = 'Selections Signed'
        DataBinding.FieldName = 'pd_SelectionsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete Date'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportShipped: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportFinalizedSalesAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReportFactor: TcxGridDBColumn
        Caption = 'Cabinet Margin'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_CheckReceived: TcxGridDBColumn
        Caption = 'Check Received'
        DataBinding.FieldName = 'pd_CheckReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportDaysBetween_Sel_Draw: TcxGridDBColumn
        Caption = 'Between Selections / Drawings'
        DataBinding.FieldName = 'DaysBetween_Sel_Draw'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportpd_DrawingsAuth: TcxGridDBColumn
        Caption = 'Drawings Signed'
        DataBinding.FieldName = 'pd_DrawingsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportDaysBetween_Prop_Sent: TcxGridDBColumn
        Caption = 'Between Meeting / Selections Signed'
        DataBinding.FieldName = 'DaysBetween_Meet_Prop'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportpd_CustomerApproval: TcxGridDBColumn
        Caption = 'Docs Sent to Builder'
        DataBinding.FieldName = 'pd_CustomerApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportpd_SurverySent1: TcxGridDBColumn
        Caption = 'Survey Sent'
        DataBinding.FieldName = 'pd_SurverySent1'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_SurveySent2: TcxGridDBColumn
        Caption = 'Survey ReSent'
        DataBinding.FieldName = 'pd_SurveySent2'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_ThirdSurvey: TcxGridDBColumn
        Caption = 'Third Survey Sent'
        DataBinding.FieldName = 'pd_ThirdSurvey'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_BouncedSurvey: TcxGridDBColumn
        Caption = 'Bounced Email'
        DataBinding.FieldName = 'pd_BouncedSurvey'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_OptOutSurvey: TcxGridDBColumn
        Caption = 'Opted Out'
        DataBinding.FieldName = 'pd_OptOutSurvey'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_SurveyReceived: TcxGridDBColumn
        Caption = 'Survey Received'
        DataBinding.FieldName = 'pd_SurveyReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportpd_owneremail: TcxGridDBColumn
        Caption = 'Homeowner eMail'
        DataBinding.FieldName = 'pd_owneremail'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvReportGreenFolderLink: TcxGridDBColumn
        Caption = 'Survey'
        DataBinding.FieldName = 'pd_SurveyLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvReportGreenFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportCons_Avg: TcxGridDBColumn
        Caption = 'Consultant Avg'
        DataBinding.FieldName = 'Cons_Avg'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;(0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvReportCompany_Avg: TcxGridDBColumn
        Caption = 'Company Avg'
        DataBinding.FieldName = 'Company_Avg'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;(0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1558
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 1509
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 464
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProductionRetailSalesReport.ButtonImageList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TToolButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefresh'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object btnResetFilters: TToolButton
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default Settings'
        Caption = 'btnResetFilters'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetFiltersClick
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnExport'
        ImageIndex = 11
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton3: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object ToolButton8: TToolButton
        Left = 391
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 17
        Style = tbsSeparator
      end
      object btnSurvey: TToolButton
        Left = 399
        Top = 0
        Caption = 'btnSurvey'
        ImageIndex = 12
        Visible = False
        OnClick = btnSurveyClick
      end
      object ToolButton6: TToolButton
        Left = 438
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 25
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 471
      Top = 2
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      Height = 38
      Width = 117
      AnchorX = 530
      AnchorY = 21
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 389
    Top = 208
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 426
    Top = 208
  end
  inherited tmrCheckUpdate: TTimer
    Left = 352
    Top = 208
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 204
    Top = 208
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 241
    Top = 208
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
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
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45559.567269537040000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 278
    Top = 208
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 315
    Top = 208
  end
  object qryReport: TFDQuery
    Connection = dmProductionRetailSalesReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE'#9'@STARTDATE DATETIME = :StartDate'
      'DECLARE'#9'@ENDDATE DATETIME = :EndDate'
      'SELECT '
      #9' JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Committed_Delivery_Date'
      #9',PS.Company_Avg'
      #9',PS.Cons_Avg'
      #9',C.Name AS Contractor'
      #9',JD.DaysBetween_Meet_Prop'
      #9',JD.DaysBetween_Sel_Draw'
      #9',CST.Factor'
      #9',JD.Finalized_Sales'
      #9',JD.Finalized_Sales_Amount'
      #9',JD.Green_Folder_Completed'
      #9',JD.Job_Name'
      #9',JD.Lot_Num'
      #9',JD.Owner'
      #9',JD.pd_ApplianceUpgradeAmount'
      #9',JD.pd_BouncedSurvey'
      #9',JD.pd_CabinetUpgradeAmount'
      #9',JD.pd_CabinetUpgradeAmount'
      #9',JD.pd_CheckReceived'
      #9',JD.pd_CustomerApproval'
      #9',JD.pd_DrawingsAuth'
      #9',JD.pd_JobContact'
      #9',JD.pd_OptOutSurvey'
      #9',JD.pd_owneremail'
      #9',JD.pd_pctDES'
      #9',JD.pd_Plan'
      #9',JD.pd_Release'
      #9',JD.pd_SelectionsAuth'
      #9',JD.pd_SurverySent1'
      #9',JD.pd_SurveyLink'
      #9',JD.pd_SurveyReceived'
      #9',JD.pd_SurveySent2'
      #9',JD.pd_ThirdSurvey'
      #9',JD.Shipped'
      #9',JD.SpecHomeID'
      #9',SH.Description AS SpecHome'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Prod_Survey PS ON JD.ID = PS.JobID'
      #9'LEFT OUTER JOIN JobCosting CST ON CST.ExternalID = JD.ID'
      'LEFT OUTER JOIN dbo.SpecHome AS SH ON SH.ID = JD.SpecHomeID'
      'WHERE JD.pd_SelectionsAuth BETWEEN @STARTDATE AND @ENDDATE')
    Left = 368
    Top = 320
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45292d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45657d
      end>
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 368
    Top = 376
  end
  object qryAllowSurvey: TFDQuery
    Connection = dmProductionRetailSalesReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT AllowProdSurvey '
      'FROM gasBinder.dbo.Users '
      'WHERE UserID = :UserID'
      '')
    Left = 120
    Top = 400
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'JakeS'
      end>
  end
  object UpdateOwnerEmail: TFDCommand
    Connection = dmProductionRetailSalesReport.conMPCS
    CommandText.Strings = (
      'UPDATE PCJobData SET pd_owneremail = LC.Email'
      'FROM PCJobData JD'
      #9'INNER JOIN Prod_Schedule_View PSV ON PSV.ID = JD.ID'
      
        #9'INNER JOIN (SELECT Job_Number, EMail FROM Leads_Contacts WHERE ' +
        'Title like '#39'Homeowner'#39') LC ON LC.Job_Number = PSV.ID'
      'WHERE PSV.pd_SelectionsAuth IS NOT NULL '
      #9'AND PSV.pd_OwnerEmail IS NULL'
      #9'AND LC.Email IS NOT NULL'
      #9'AND LEN(LC.Email) > 0')
    Left = 232
    Top = 392
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 544
    Top = 248
  end
end
