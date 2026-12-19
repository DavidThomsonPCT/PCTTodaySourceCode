inherited frmProductGFCIssues: TfrmProductGFCIssues
  Left = 2795
  Top = 180
  Caption = 'GFC Issues'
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
    Images = dmProductGFCIssues.imgList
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
      GridLink = grdGFCIssues
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdGFCIssues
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
      GridLink = grdGFCIssues
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdGFCIssues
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
  object grdGFCIssues: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1073
    Height = 583
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1069
    ExplicitHeight = 582
    object tvGFCIssues: TcxGridDBTableView
      OnDblClick = tvGFCIssuesDblClick
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsGFCIssues
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          FieldName = 'JobNum'
          Column = tvGFCIssuesJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvGFCIssuesJobNum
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
      Styles.ContentOdd = dmProductGFCIssues.styOddRow
      OnCustomDrawColumnHeader = tvGFCIssuesCustomDrawColumnHeader
      object tvGFCIssuesJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGFCIssuesProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvGFCIssuesProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvGFCIssuesProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvGFCIssuesProductLineStylesGetContentStyle
        Width = 95
      end
      object tvGFCIssuesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvGFCIssuesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvGFCIssuesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvGFCIssuesSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvGFCIssuesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvGFCIssuesJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvGFCIssuesGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvGFCIssuesSalesEngineeringReview: TcxGridDBColumn
        Caption = 'Sales Engineering Review'
        DataBinding.FieldName = 'SalesEngReview'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvGFCIssuesProductGFCIssuesAnsw: TcxGridDBColumn
        Caption = 'Sales Issues Returned'
        DataBinding.FieldName = 'ProductGFCIssuesAnsw'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvGFCIssuesImplement_Sales_Issues: TcxGridDBColumn
        Caption = 'Sales Issues Implemented'
        DataBinding.FieldName = 'Implement_Sales_Issues'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvGFCIssuesSales_Issues_Completed: TcxGridDBColumn
        Caption = 'Sales Issues Completed'
        DataBinding.FieldName = 'Sales_Issues_Completed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvGFCIssuesTotal_ProductGFCIssues: TcxGridDBColumn
        Caption = 'Total Issues'
        DataBinding.FieldName = 'TotalIssues'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvGFCIssuesPending_ProductGFCIssues: TcxGridDBColumn
        Caption = 'Unresolved Issues'
        DataBinding.FieldName = 'PendingIssues'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
    end
    object lvGFCIssues: TcxGridLevel
      GridView = tvGFCIssues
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
      Component = grdGFCIssues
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
      ReportDocument.CreationDate = 45069.588303668980000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsGFCIssues: TDataSource
    DataSet = qryGFCIssues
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
  object qryGFCIssues: TFDQuery
    Connection = dmProductGFCIssues.conMPCS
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
      #9#9'INNER JOIN ProductGFCIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 2'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM CounterTop_Jobs A'
      #9#9'INNER JOIN ProductGFCIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 3'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Floor_Jobs A'
      #9#9'INNER JOIN ProductGFCIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 4'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Tile_Jobs A'
      #9#9'INNER JOIN ProductGFCIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 5'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Wood_Jobs A'
      #9#9'INNER JOIN ProductGFCIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 6'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Carpet_Jobs A'
      #9#9'INNER JOIN ProductGFCIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 7'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Window_Jobs A'
      #9#9'INNER JOIN ProductGFCIssues I ON I.ProductID = A.ID'
      #9'WHERE I.ProductLineID = 58'
      #9'GROUP BY A.JobID, I.ProductID, I.ProductLineID '
      #9'UNION ALL'
      #9'SELECT A.JobID, I.ProductID, I.ProductLineID '
      #9#9',COUNT(I.ID) AS TotalIssues'
      
        #9#9',COUNT(I.ID) - SUM(CASE WHEN I.SolutionImplementedDate IS NULL' +
        ' THEN 0 ELSE 1 END) AS PendingIssues'
      #9'FROM Design_Jobs A'
      #9#9'INNER JOIN ProductGFCIssues I ON I.ProductID = A.ID'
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
