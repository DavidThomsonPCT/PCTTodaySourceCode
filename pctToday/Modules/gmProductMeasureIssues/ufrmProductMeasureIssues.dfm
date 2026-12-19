inherited frmProductMeasureIssues: TfrmProductMeasureIssues
  Left = 2795
  Top = 180
  Caption = 'Sales Measure Issues'
  ClientHeight = 641
  ClientWidth = 1073
  Position = poOwnerFormCenter
  ExplicitWidth = 1087
  ExplicitHeight = 681
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 622
    Width = 1073
    ExplicitTop = 621
    ExplicitWidth = 1069
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1073
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmProductMeasureIssues.imgList
    TabOrder = 1
    ExplicitWidth = 1069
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
      GridLink = grdMeasureIssues
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdMeasureIssues
    end
    object ToolButton2: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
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
    object ToolButton3: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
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
      GridLink = grdMeasureIssues
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdMeasureIssues
    end
    object ToolButton4: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object grdMeasureIssues: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1073
    Height = 583
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1069
    ExplicitHeight = 582
    object tvMeasureIssues: TcxGridDBTableView
      OnDblClick = tvMeasureIssuesDblClick
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsMeasureIssues
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          FieldName = 'JobNum'
          Column = tvMeasureIssuesJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvMeasureIssuesJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.UseLongDateFormat = False
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.HideFocusRectOnExit = False
      OptionsSelection.UnselectFocusedRecordOnExit = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProductMeasureIssues.styOddRow
      OnCustomDrawColumnHeader = tvMeasureIssuesCustomDrawColumnHeader
      object tvMeasureIssuesJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMeasureIssuesProductID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMeasureIssuesProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMeasureIssuesProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvMeasureIssuesProductLineStylesGetContentStyle
        Width = 95
      end
      object tvMeasureIssuesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvMeasureIssuesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvMeasureIssuesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMeasureIssuesSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvMeasureIssuesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMeasureIssuesJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMeasureIssuesGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMeasureIssuesSalesEngineeringReview: TcxGridDBColumn
        Caption = 'Sales Engineering Review'
        DataBinding.FieldName = 'SalesEngReview'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMeasureIssuesProductMeasureIssuesAnsw: TcxGridDBColumn
        Caption = 'Sales Issues Returned'
        DataBinding.FieldName = 'ProductMeasureIssuesAnsw'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMeasureIssuesImplement_Sales_Issues: TcxGridDBColumn
        Caption = 'Sales Issues Implemented'
        DataBinding.FieldName = 'Implement_Sales_Issues'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMeasureIssuesSales_Issues_Completed: TcxGridDBColumn
        Caption = 'Sales Issues Completed'
        DataBinding.FieldName = 'Sales_Issues_Completed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMeasureIssuesTotal_ProductMeasureIssues: TcxGridDBColumn
        Caption = 'Total Issues'
        DataBinding.FieldName = 'TotalIssues'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMeasureIssuesPending_ProductMeasureIssues: TcxGridDBColumn
        Caption = 'Unresolved Issues'
        DataBinding.FieldName = 'PendingIssues'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
    end
    object lvMeasureIssues: TcxGridLevel
      GridView = tvMeasureIssues
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 448
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 480
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 416
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 132
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 382
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdMeasureIssues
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Sales Issues Grid')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45077.627079780090000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsMeasureIssues: TDataSource
    DataSet = qryMeasureIssues
    Left = 440
    Top = 264
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 128
    Top = 216
  end
  object qryMeasureIssues: TFDQuery
    Connection = dmProductMeasureIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Sales_Initial'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',ISS.ProductLineID'
      #9',PL.ProductLine'
      #9',ISS.ProductID'
      #9',ISS.TotalIssues'
      #9',ISS.PendingIssues'
      'FROM PCJobData JD'
      #9'INNER JOIN'
      #9'('
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Appliance_Jobs A'
      #9#9'INNER JOIN ProductMeasureIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 2'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM CounterTop_Jobs A'
      #9#9'INNER JOIN ProductMeasureIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 3'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Floor_Jobs A'
      #9#9'INNER JOIN ProductMeasureIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 4'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Tile_Jobs A'
      #9#9'INNER JOIN ProductMeasureIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 5'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Wood_Jobs A'
      #9#9'INNER JOIN ProductMeasureIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 6'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Carpet_Jobs A'
      #9#9'INNER JOIN ProductMeasureIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 7'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Window_Jobs A'
      #9#9'INNER JOIN ProductMeasureIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 58'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Design_Jobs A'
      #9#9'INNER JOIN ProductMeasureIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 9'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9' ) ISS ON ISS.JobID = JD.ID'
      #9' INNER JOIN ProductLine PL ON PL.ID = ISS.ProductLineID'
      'WHERE (COALESCE(JD.Sales_Initial, '#39#39') NOT LIKE '#39'IT'#39')'
      '')
    Left = 440
    Top = 216
  end
end
