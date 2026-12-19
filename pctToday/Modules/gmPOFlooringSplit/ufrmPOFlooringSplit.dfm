inherited frmPOFlooringSplit: TfrmPOFlooringSplit
  Left = 2104
  Top = 53
  Caption = 'Split  Flooring PO into Tile, Wood, Carpet'
  ClientHeight = 838
  ClientWidth = 1258
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  ExplicitWidth = 1276
  ExplicitHeight = 879
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 819
    Width = 1258
    ExplicitTop = 819
    ExplicitWidth = 1258
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1258
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 296
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPOFlooringSplit.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOFlooringSplit
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOFlooringSplit
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOFlooringSplit
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOFlooringSplit
      end
    end
  end
  object grdPOFlooringSplit: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1258
    Height = 778
    Align = alClient
    TabOrder = 2
    object tvPOFlooringSplit: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvPOFlooringSplitEditing
      DataController.DataSource = dsPO
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPOFlooringSplitPO_Num
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPOFlooringSplitAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPOFlooringSplitPO_Num
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPOFlooringSplitAmount
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPOFlooringSplit.styOddRow
      OnCustomDrawColumnHeader = tvPOFlooringSplitCustomDrawColumnHeader
      object tvPOFlooringSplitProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Flooring'
          'Tile'
          'Wood'
          'Carpet')
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPOFlooringSplitProductLineStylesGetContentStyle
        Width = 75
      end
      object tvPOFlooringSplitPO_Num: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PO_Num'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOFlooringSplitPOType: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPOFlooringSplitJobNumPart: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobnumPart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOFlooringSplitContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPOFlooringSplitJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPOFlooringSplitJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPOFlooringSplitFloorDescription: TcxGridDBColumn
        Caption = 'Floor Description'
        DataBinding.FieldName = 'FloorDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPOFlooringSplitSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 46
      end
      object tvPOFlooringSplitFLSalesRep: TcxGridDBColumn
        Caption = 'FL. Sales Rep'
        DataBinding.FieldName = 'FLSalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPOFlooringSplitInstallPO: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'InstallPO'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Items = <>
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOFlooringSplitPOComments: TcxGridDBColumn
        Caption = 'PO Comments'
        DataBinding.FieldName = 'POComments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPOFlooringSplitVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPOFlooringSplitCostAccrualDate: TcxGridDBColumn
        Caption = 'Cost Accrual Date'
        DataBinding.FieldName = 'CostAccrualDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOFlooringSplitDate_Issued: TcxGridDBColumn
        Caption = 'Issued Date'
        DataBinding.FieldName = 'Date_Issued'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPOFlooringSplitIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPOFlooringSplitStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 104
      end
      object tvPOFlooringSplitAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPOFlooringSplitHasFloorLines: TcxGridDBColumn
        Caption = 'Has TWC'
        DataBinding.FieldName = 'HasFloorLines'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOFlooringSplitJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvPOFlooringSplit: TcxGridLevel
      GridView = tvPOFlooringSplit
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 338
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 375
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 302
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 411
    Top = 4
  end
  object datPO: TADODataSet
    Connection = dmPOFlooringSplit.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'PO.PO_Num'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.' +
      'Part) = 0 THEN CAST(JD.JobNUm AS VARCHAR(10)) ELSE  CAST(JD.JobN' +
      'Um AS VARCHAR(10)) + '#39'-'#39'+JD.Part END AS JobnumPart'#13#10#9',JD.Job_Nam' +
      'e'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10#9',' +
      'C.Name AS Contractor'#13#10#9',PO.Date_Issued'#13#10#9',PO.Issued_By'#13#10#9',PO.POT' +
      'ype'#13#10#9',PO.ProductLine'#13#10#9',PO.Description AS POComments'#13#10#9',COALESC' +
      'E(V.CompanyName, PO.Vendor) AS Vendor'#13#10#9',PO.Stage'#13#10#9',PO.InstallP' +
      'O'#13#10#9',PO.Amount'#13#10#9',COALESCE(PO.CostDate,FJ.DeliveryInstall_Comple' +
      'te) AS CostAccrualDate'#13#10#9',FL.HasFloorLines'#13#10#9',FJ.Description AS ' +
      'FloorDescription'#13#10#9',FJ.SalesRep AS FLSalesRep'#13#10'FROM _MTO_Purchas' +
      'eOrders PO'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = PO.JobID'#13#10#9'LEFT ' +
      'OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER J' +
      'OIN Vendor V ON V.VendorID = PO.VendorID'#13#10#9'LEFT OUTER JOIN vFloo' +
      'rLines FL ON FL.JobID = PO.JobID'#13#10#9'LEFT OUTER JOIN Floor_Jobs FJ' +
      ' ON FJ.JobID = PO.JobID'#13#10'WHERE ProductLine IN ('#39'Flooring'#39','#39'Tile'#39 +
      ','#39'Wood'#39','#39'Carpet'#39')'#13#10
    FieldDefs = <
      item
        Name = 'PO_Num'
        Attributes = [faReadonly, faFixed]
        DataType = ftAutoInc
      end
      item
        Name = 'JobNum'
        Attributes = [faFixed]
        DataType = ftFloat
      end
      item
        Name = 'Part'
        DataType = ftWideString
        Size = 10
      end
      item
        Name = 'JobnumPart'
        Attributes = [faReadonly]
        DataType = ftWideString
        Size = 21
      end
      item
        Name = 'Job_Name'
        DataType = ftWideString
        Size = 125
      end
      item
        Name = 'Job_Location'
        DataType = ftWideString
        Size = 125
      end
      item
        Name = 'Sales_Initial'
        DataType = ftWideString
        Size = 10
      end
      item
        Name = 'JobFolderLink'
        DataType = ftWideString
        Size = 150
      end
      item
        Name = 'Contractor'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'Date_Issued'
        Attributes = [faFixed]
        DataType = ftDateTime
      end
      item
        Name = 'Issued_By'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'POType'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'ProductLine'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'POComments'
        DataType = ftWideString
        Size = 200
      end
      item
        Name = 'Vendor'
        Attributes = [faReadonly]
        DataType = ftWideString
        Size = 100
      end
      item
        Name = 'Stage'
        Attributes = [faReadonly]
        DataType = ftString
        Size = 17
      end
      item
        Name = 'InstallPO'
        Attributes = [faFixed]
        DataType = ftBoolean
      end
      item
        Name = 'Amount'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'CostAccrualDate'
        Attributes = [faReadonly, faFixed]
        DataType = ftDateTime
      end
      item
        Name = 'HasFloorLines'
        Attributes = [faReadonly]
        DataType = ftString
        Size = 8000
      end
      item
        Name = 'FloorDescription'
        DataType = ftMemo
      end
      item
        Name = 'FLSalesRep'
        DataType = ftWideString
        Size = 30
      end>
    Parameters = <>
    StoreDefs = True
    Left = 128
    Top = 160
  end
  object dsPO: TDataSource
    DataSet = datPO
    Left = 128
    Top = 208
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 184
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 448
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPOFlooringSplit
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
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44833.539177731480000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object srProductLines: TcxStyleRepository
    Left = 280
    Top = 176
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
