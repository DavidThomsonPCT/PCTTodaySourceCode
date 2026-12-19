inherited frmSalesIssues: TfrmSalesIssues
  Left = 2795
  Top = 180
  Caption = 'Sales Issues'
  ClientHeight = 641
  ClientWidth = 1018
  Position = poOwnerFormCenter
  ExplicitWidth = 1036
  ExplicitHeight = 682
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 622
    Width = 1018
    ExplicitTop = 622
    ExplicitWidth = 1018
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1018
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmSalesIssues.imgList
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
      GridLink = grdSalesIssues
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdSalesIssues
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
      GridLink = grdSalesIssues
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdSalesIssues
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
  object grdSalesIssues: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1018
    Height = 583
    Align = alClient
    TabOrder = 2
    object tvSalesIssues: TcxGridDBTableView
      OnDblClick = tvSalesIssuesDblClick
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsSalesIssues
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'JobNum'
          Column = tvSalesIssuesJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvSalesIssuesJobNum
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
      Styles.ContentOdd = dmSalesIssues.styOddRow
      OnCustomDrawColumnHeader = tvSalesIssuesCustomDrawColumnHeader
      object tvSalesIssuesJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesIssuesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesIssuesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvSalesIssuesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesIssuesSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvSalesIssuesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesIssuesJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesIssuesGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesIssuesSalesEngineeringReview: TcxGridDBColumn
        Caption = 'Sales Engineering Review'
        DataBinding.FieldName = 'SalesEngReview'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesIssuesSalesIssuesAnsw: TcxGridDBColumn
        Caption = 'Sales Issues Returned'
        DataBinding.FieldName = 'SalesIssuesAnsw'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesIssuesImplement_Sales_Issues: TcxGridDBColumn
        Caption = 'Sales Issues Implemented'
        DataBinding.FieldName = 'Implement_Sales_Issues'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesIssuesSales_Issues_Completed: TcxGridDBColumn
        Caption = 'Sales Issues Completed'
        DataBinding.FieldName = 'Sales_Issues_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesIssuesTotal_SalesIssues: TcxGridDBColumn
        Caption = 'Total Issues'
        DataBinding.FieldName = 'Total_SalesIssues'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesIssuesPending_SalesIssues: TcxGridDBColumn
        Caption = 'Unresolved Issues'
        DataBinding.FieldName = 'Pending_SalesIssues'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
    end
    object lvSalesIssues: TcxGridLevel
      GridView = tvSalesIssues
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
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 342
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSalesIssues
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
        'Sales Issues Grid')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44503.513384606480000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qrySalesIssues: TADODataSet
    Connection = dmSalesIssues.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Contracto' +
      'r'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Gr' +
      'een_Folder_Completed'#13#10#9',JD.SalesEngReview'#13#10#9',CTL.SalesIssuesAnsw' +
      #13#10#9',JD.Implement_Sales_Issues'#13#10#9',JD.Sales_Issues_Completed'#13#10#9',JD' +
      '.Total_SalesIssues'#13#10#9',JD.Pending_SalesIssues'#13#10'FROM PCJobData JD'#13 +
      #10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE (COA' +
      'LESCE(JD.Sales_Initial, '#39#39') NOT LIKE '#39'IT'#39')'#13#10#9'AND (JD.Green_Folde' +
      'r_Completed IS NOT NULL) '#13#10#9'AND (JD.Sales_Issues_Completed IS NU' +
      'LL)'#13#10'    AND (CTL.Lost_Sales_Date IS NULL) '#13#10#9'AND (CTL.bidresult' +
      'date IS NULL) '#13#10#9'AND (JD.Qualifying_Close_Date IS NULL) '#13#10#9'AND (' +
      'JD.Finalized_Sales IS NULL)'
    Parameters = <>
    Left = 544
    Top = 336
  end
  object dsSalesIssues: TDataSource
    DataSet = qrySalesIssues
    Left = 544
    Top = 400
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 336
    Top = 248
  end
end
