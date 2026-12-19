inherited frmProductLineActivityReport: TfrmProductLineActivityReport
  Left = 2104
  Top = 53
  Caption = 'ProductLine Activity Report'
  ClientHeight = 818
  ClientWidth = 1299
  Position = poOwnerFormCenter
  ExplicitWidth = 1313
  ExplicitHeight = 858
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 799
    Width = 1299
    ExplicitTop = 798
    ExplicitWidth = 1295
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 41
    Width = 1299
    Height = 758
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1295
    ExplicitHeight = 757
    object grdSalesActive: TcxGrid
      Left = 1
      Top = 1
      Width = 1297
      Height = 756
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdSalesActiveActiveTabChanged
      ExplicitWidth = 1293
      ExplicitHeight = 755
      object tvActiveStage: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsActiveStage
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveStageStageAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveStageStageDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveStageStageAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveStageStageDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductLineActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiveStageProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvActiveStageProductLineStylesGetContentStyle
          Width = 100
        end
        object tvActiveStageReportStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'ReportStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveStageJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveStageJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveStagePart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveStageStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageStageAmount: TcxGridDBColumn
          Caption = 'Stage Amount'
          DataBinding.FieldName = 'StageAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageSalesClass: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'SalesClass'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiveStageLead_Provider: TcxGridDBColumn
          Caption = 'Lead Provider'
          DataBinding.FieldName = 'Lead_Provider'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageLead_Type: TcxGridDBColumn
          Caption = 'Lead Type'
          DataBinding.FieldName = 'Lead_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageLead_Category: TcxGridDBColumn
          Caption = 'Lead Category'
          DataBinding.FieldName = 'Lead_Category'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageLead_Source: TcxGridDBColumn
          Caption = 'Lead Source'
          DataBinding.FieldName = 'Lead_Source'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageArchitect: TcxGridDBColumn
          DataBinding.FieldName = 'Architect'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageDesigner: TcxGridDBColumn
          DataBinding.FieldName = 'Designer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageSalesRep: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'SalesRep'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 1
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveStageBidSentDate: TcxGridDBColumn
          Caption = 'Bid Sent Date'
          DataBinding.FieldName = 'BidSentDate'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object tvActiveStageBidSentAmount: TcxGridDBColumn
          Caption = 'Bid Sent Amount'
          DataBinding.FieldName = 'BidSentAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageSoldDate: TcxGridDBColumn
          Caption = 'Sold Date'
          DataBinding.FieldName = 'SoldDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageSoldAmount: TcxGridDBColumn
          Caption = 'Sold Amount'
          DataBinding.FieldName = 'SoldAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageFinalizeAmount: TcxGridDBColumn
          Caption = 'Finalize Amount'
          DataBinding.FieldName = 'FinalizeAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvActiveStage: TcxGridLevel
        Caption = 'Active Stage'
        GridView = tvActiveStage
      end
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1299
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    ExplicitWidth = 1295
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      GradientEndColor = clBtnFace
      Images = dmProductLineActivityReport.imgList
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
        Caption = 'Refresh Data'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesActive
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesActive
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
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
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
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesActive
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesActive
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
        Caption = 'Export to Excel'
        ImageIndex = 15
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 360
        Top = 0
        Caption = 'Date Range'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 423
      Top = 10
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 374
    Top = 312
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 374
    Top = 366
  end
  inherited tmrCheckUpdate: TTimer
    Left = 374
    Top = 252
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 124
    Top = 456
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 376
    Top = 424
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Active Bids for Week Ending'
    Version = 0
    Left = 230
    Top = 251
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSalesActive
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
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Sales Active Report'
      ReportDocument.CreationDate = 45215.311988657410000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSalesActive
    PopupMenus = <>
    Left = 230
    Top = 202
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 230
    Top = 298
  end
  object dsActiveStage: TDataSource
    DataSet = qryActiveStage
    Left = 520
    Top = 361
  end
  object qryActiveStage: TFDQuery
    Connection = dmProductLineActivityReport.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :Date'
      'DECLARE @TOMORROW DATETIME'
      ''
      'SET @TOMORROW = DATEADD(dd, 1, @DATE)'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Appliance'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'1 - Bid Jobs'#39' AS ReportStage'
      #9',AJ.BidSent_Date AS StageDate'
      #9',AJ.BidSent_Amount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vApplianceStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        #9'AND (CONVERT(VARCHAR(10),AJ.BidSent_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.BidSent_Date IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) > CONVERT(VARCHAR(10' +
        '),@DATE,120) OR AJ.Sold_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARCH' +
        'AR(10),@DATE,120)  OR AJ.Finalized_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.LostBid_Date,120) >= CONVERT(VARCHA' +
        'R(10),@TOMORROW,120) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Appliance'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'2 - Sold Jobs'#39' AS ReportStage'
      #9',AJ.Sold_Date AS StageDate'
      #9',AJ.Sold_Amount StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vApplianceStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.Sold_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VA' +
        'RCHAR(10),@DATE,120) OR AJ.Finalized_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Appliance'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'3 - Ready Ship'#39' AS ReportStage'
      #9',AJ.Finalized_Date AS StageDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vApplianceStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.OrderComplete_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120) AND AJ.OrderComplete_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),COALESCE(AJ.DeliveryInstall_Complet' +
        'e,AJ.InstallStart_Date,AJ.InstallInspected_Complete),120) > '
      
        #9#9'CONVERT(VARCHAR(10),@DATE,120) OR COALESCE(AJ.DeliveryInstall_' +
        'Complete,AJ.InstallStart_Date,AJ.InstallInspected_Complete) IS N' +
        'ULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      #9
      'UNION ALL '
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Solid Surface'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'1 - Bid Jobs'#39' AS ReportStage'
      #9',AJ.BidSent_Date AS StageDate'
      #9',AJ.BidSent_Amount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN CounterTop_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vCounterTopStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        #9'AND (CONVERT(VARCHAR(10),AJ.BidSent_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.BidSent_Date IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) > CONVERT(VARCHAR(10' +
        '),@DATE,120) OR AJ.Sold_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARCH' +
        'AR(10),@DATE,120)  OR AJ.Finalized_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.LostBid_Date,120) >= CONVERT(VARCHA' +
        'R(10),@TOMORROW,120) OR AJ.LostBid_Date IS NULL)'
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Solid Surface'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'2 - Sold Jobs'#39' AS ReportStage'
      #9',AJ.Sold_Date AS StageDate'
      #9',AJ.Sold_Amount StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN CounterTop_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vCounterTopStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.Sold_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VA' +
        'RCHAR(10),@DATE,120) OR AJ.Finalized_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Solid Surface'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'3 - Ready Ship'#39' AS ReportStage'
      #9',AJ.Finalized_Date AS StageDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN CounterTop_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vCounterTopStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) <= CONVERT(V' +
        'ARCHAR(10),@DATE,120) AND AJ.Finalized_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.DeliveryInstall_Complete,120) > ' +
        'CONVERT(VARCHAR(10),@DATE,120) OR AJ.DeliveryInstall_Complete IS' +
        ' NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      'UNION ALL'
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Tile'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'1 - Bid Jobs'#39' AS ReportStage'
      #9',AJ.BidSent_Date AS StageDate'
      #9',AJ.BidSent_Amount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Tile_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vTileStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        #9'AND (CONVERT(VARCHAR(10),AJ.BidSent_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.BidSent_Date IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) > CONVERT(VARCHAR(10' +
        '),@DATE,120) OR AJ.Sold_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARCH' +
        'AR(10),@DATE,120)  OR AJ.Finalized_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.LostBid_Date,120) >= CONVERT(VARCHA' +
        'R(10),@TOMORROW,120) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Tile'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'2 - Sold Jobs'#39' AS ReportStage'
      #9',AJ.Sold_Date AS StageDate'
      #9',AJ.Sold_Amount StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Tile_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vTileStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.Sold_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VA' +
        'RCHAR(10),@DATE,120) OR AJ.Finalized_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Tile'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'3 - Ready Ship'#39' AS ReportStage'
      #9',AJ.Finalized_Date AS StageDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Tile_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vTileStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) <= CONVERT(V' +
        'ARCHAR(10),@DATE,120) AND AJ.Finalized_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.DeliveryInstall_Complete,120) > ' +
        'CONVERT(VARCHAR(10),@DATE,120) OR AJ.DeliveryInstall_Complete IS' +
        ' NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      #9
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Wood'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'1 - Bid Jobs'#39' AS ReportStage'
      #9',AJ.BidSent_Date AS StageDate'
      #9',AJ.BidSent_Amount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Wood_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vWoodStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        #9'AND (CONVERT(VARCHAR(10),AJ.BidSent_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.BidSent_Date IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) > CONVERT(VARCHAR(10' +
        '),@DATE,120) OR AJ.Sold_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARCH' +
        'AR(10),@DATE,120)  OR AJ.Finalized_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.LostBid_Date,120) >= CONVERT(VARCHA' +
        'R(10),@TOMORROW,120) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Wood'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'2 - Sold Jobs'#39' AS ReportStage'
      #9',AJ.Sold_Date AS StageDate'
      #9',AJ.Sold_Amount StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Wood_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vWoodStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.Sold_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VA' +
        'RCHAR(10),@DATE,120) OR AJ.Finalized_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Wood'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'3 - Ready Ship'#39' AS ReportStage'
      #9',AJ.Finalized_Date AS StageDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Wood_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vWoodStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) <= CONVERT(V' +
        'ARCHAR(10),@DATE,120) AND AJ.Finalized_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.DeliveryInstall_Complete,120) > ' +
        'CONVERT(VARCHAR(10),@DATE,120) OR AJ.DeliveryInstall_Complete IS' +
        ' NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      #9
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Carpet'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'1 - Bid Jobs'#39' AS ReportStage'
      #9',AJ.BidSent_Date AS StageDate'
      #9',AJ.BidSent_Amount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Carpet_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vCarpetStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        #9'AND (CONVERT(VARCHAR(10),AJ.BidSent_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.BidSent_Date IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) > CONVERT(VARCHAR(10' +
        '),@DATE,120) OR AJ.Sold_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARCH' +
        'AR(10),@DATE,120)  OR AJ.Finalized_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.LostBid_Date,120) >= CONVERT(VARCHA' +
        'R(10),@TOMORROW,120) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Carpet'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'2 - Sold Jobs'#39' AS ReportStage'
      #9',AJ.Sold_Date AS StageDate'
      #9',AJ.Sold_Amount StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Carpet_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vCarpetStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.Sold_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VA' +
        'RCHAR(10),@DATE,120) OR AJ.Finalized_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Carpet'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'3 - Ready Ship'#39' AS ReportStage'
      #9',AJ.Finalized_Date AS StageDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Carpet_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vCarpetStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) <= CONVERT(V' +
        'ARCHAR(10),@DATE,120) AND AJ.Finalized_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.DeliveryInstall_Complete,120) > ' +
        'CONVERT(VARCHAR(10),@DATE,120) OR AJ.DeliveryInstall_Complete IS' +
        ' NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      #9
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Window'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'1 - Bid Jobs'#39' AS ReportStage'
      #9',AJ.BidSent_Date AS StageDate'
      #9',AJ.BidSent_Amount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Window_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vWindowStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        #9'AND (CONVERT(VARCHAR(10),AJ.BidSent_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.BidSent_Date IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) > CONVERT(VARCHAR(10' +
        '),@DATE,120) OR AJ.Sold_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARCH' +
        'AR(10),@DATE,120)  OR AJ.Finalized_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.LostBid_Date,120) >= CONVERT(VARCHA' +
        'R(10),@TOMORROW,120) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Window'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'2 - Sold Jobs'#39' AS ReportStage'
      #9',AJ.Sold_Date AS StageDate'
      #9',AJ.Sold_Amount StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Window_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vWindowStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.Sold_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VA' +
        'RCHAR(10),@DATE,120) OR AJ.Finalized_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Window'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'3 - Ready Ship'#39' AS ReportStage'
      #9',AJ.Finalized_Date AS StageDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Window_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vWindowStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.OrderComplete_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120) AND AJ.OrderComplete_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),COALESCE(AJ.DeliveryInstall_Complet' +
        'e,AJ.InstallStart_Date,AJ.InstallInspected_Complete),120) > '
      
        #9#9'CONVERT(VARCHAR(10),@DATE,120) OR COALESCE(AJ.DeliveryInstall_' +
        'Complete,AJ.InstallStart_Date,AJ.InstallInspected_Complete) IS N' +
        'ULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      #9
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Design'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'1 - Bid Jobs'#39' AS ReportStage'
      #9',AJ.BidSent_Date AS StageDate'
      #9',AJ.BidSent_Amount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Design_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vDesignStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        #9'AND (CONVERT(VARCHAR(10),AJ.BidSent_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.BidSent_Date IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) > CONVERT(VARCHAR(10' +
        '),@DATE,120) OR AJ.Sold_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARCH' +
        'AR(10),@DATE,120)  OR AJ.Finalized_Date IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),AJ.LostBid_Date,120) >= CONVERT(VARCHA' +
        'R(10),@TOMORROW,120) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Design'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'2 - Sold Jobs'#39' AS ReportStage'
      #9',AJ.Sold_Date AS StageDate'
      #9',AJ.Sold_Amount StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Design_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vDesignStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) <= CONVERT(VARCHA' +
        'R(10),@DATE,120) AND AJ.Sold_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VA' +
        'RCHAR(10),@DATE,120) OR AJ.Finalized_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Design'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'3 - Ready Ship'#39' AS ReportStage'
      #9',AJ.Finalized_Date AS StageDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',AJ.SalesRep AS SalesRep'
      #9',AJ.BidSent_Date AS BidDate'
      #9',AJ.BidSent_Amount AS BidAmount'
      #9',AJ.Sold_Date AS SoldDate'
      #9',AJ.Sold_Amount SoldAmount'
      #9',AJ.Finalized_Date AS FinalizedDate'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN Design_Jobs AJ ON AJ.JobID = JD.ID'
      #9'INNER JOIN vDesignStage APS ON APS.ID = AJ.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),AJ.OrderComplete_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120) AND AJ.OrderComplete_Date IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),COALESCE(AJ.DeliveryInstall_Complet' +
        'e,AJ.InstallStart_Date,AJ.InstallInspected_Complete),120) > '
      
        #9#9'CONVERT(VARCHAR(10),@DATE,120) OR COALESCE(AJ.DeliveryInstall_' +
        'Complete,AJ.InstallStart_Date,AJ.InstallInspected_Complete) IS N' +
        'ULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVE' +
        'RT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'
      #9
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Cabinets'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'1 - Bid Jobs'#39' AS ReportStage'
      #9',CTL.bidsubmitted AS StageDate'
      #9',CTL.bidamount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS SalesRep'
      #9',CTL.bidsubmitted  AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount SoldAmount'
      #9',JD.Finalized_Sales_Amount  AS FinalizedDate'
      #9',ISNULL(JD.Finalized_Sales_Amount ,0)  AS FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStagewithIdx APS ON APS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        #9'AND (CONVERT(VARCHAR(10),bidsubmitted,120) <= CONVERT(VARCHAR(1' +
        '0),@DATE,120) AND bidsubmitted IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Approved_Sales,120) > CONVERT(VARCHAR(' +
        '10),@DATE,120) OR Approved_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARCHAR' +
        '(10),@DATE,120)  OR Finalized_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),bidresultdate,120) >= CONVERT(VARCHAR(' +
        '10),@TOMORROW,120) OR bidresultdate IS NULL)'
      ''
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Cabinets'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'2 - Sold Jobs'#39' AS ReportStage'
      #9',JD.Approved_Sales AS StageDate'
      #9',JD.Sales_Amount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS SalesRep'
      #9',CTL.bidsubmitted  AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount SoldAmount'
      #9',JD.Finalized_Sales_Amount  AS FinalizedDate'
      #9',ISNULL(JD.Finalized_Sales_Amount ,0)  AS FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStagewithIdx APS ON APS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),Approved_Sales,120) <= CONVERT(VARC' +
        'HAR(10),@DATE,120) AND Approved_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARC' +
        'HAR(10),@DATE,120) OR Finalized_Sales IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@DATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      ''
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9','#39'Cabinets'#39' AS ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9','#39'3 - Ready Ship'#39' AS ReportStage'
      #9',JD.Finalized_Sales AS StageDate'
      #9',JD.Finalized_Sales_Amount AS StageAmount'
      #9',JD.Sales_Class AS SalesClass'
      #9',LS.Lead_Provider AS LeadProvider'
      #9',LS.Lead_Type AS LeadType'
      #9',LS.Lead_Category AS LeadCategory'
      #9',LS.Lead_Source AS LeadSource'
      #9',C.Name AS Contractor'#9
      #9',PP.ProjectType'
      #9',A.Name AS Architect'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS SalesRep'
      #9',CTL.bidsubmitted  AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount SoldAmount'
      #9',JD.Finalized_Sales_Amount  AS FinalizedDate'
      #9',ISNULL(JD.Finalized_Sales_Amount ,0)  AS FinalizedAmount'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStagewithIdx APS ON APS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) <= CONVERT(VAR' +
        'CHAR(10),@DATE,120) AND Finalized_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Shipped,120) > CONVERT(VARCHAR(10),' +
        '@DATE,120) OR Shipped IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@DATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      '')
    Left = 521
    Top = 289
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45200d
      end>
  end
end
