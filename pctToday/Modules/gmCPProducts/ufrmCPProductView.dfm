object frmCPProductView: TfrmCPProductView
  Left = 0
  Top = 0
  Caption = 'Product Main View'
  ClientHeight = 811
  ClientWidth = 1425
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1425
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1421
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCPProducts.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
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
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1425
    Height = 770
    Align = alClient
    Buttons = []
    Caption = 'Product Main View'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1421
    ExplicitHeight = 769
    object grdProducts: TcxGrid
      Left = 1
      Top = 24
      Width = 1417
      Height = 739
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1413
      ExplicitHeight = 738
      object tvProducts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvProductsEditing
        DataController.DataSource = dsProducts
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'SKUID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCPProducts.styOddRow
        OnCustomDrawColumnHeader = tvProductsCustomDrawColumnHeader
        object tvProductsSKUID: TcxGridDBColumn
          DataBinding.FieldName = 'SKUID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProductsProductType: TcxGridDBColumn
          DataBinding.FieldName = 'Product Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 91
        end
        object tvProductsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 203
        end
        object tvProductsVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvProductsSlabSizeWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Slab Size (Width)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvProductsSlabSizeHeight: TcxGridDBColumn
          DataBinding.FieldName = 'Slab Size (Height)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvProductsMaterialCostSqft: TcxGridDBColumn
          DataBinding.FieldName = 'Material Cost (Sqft)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object tvProductsMaterialTaxMarkupSqft: TcxGridDBColumn
          DataBinding.FieldName = 'Material Tax Markup (Sqft)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvProductsMaterialDeliveryMarkupSqft: TcxGridDBColumn
          DataBinding.FieldName = 'Material Delivery Markup (Sqft)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvProductsTotalMaterialCostSqft: TcxGridDBColumn
          DataBinding.FieldName = 'Total Material Cost (Sqft)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvProductsWasteFactor: TcxGridDBColumn
          DataBinding.FieldName = 'Standard Waste'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvProductsPDSPriceGroup: TcxGridDBColumn
          DataBinding.FieldName = 'PDS Price Group'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvProductsPDSGroupCost: TcxGridDBColumn
          DataBinding.FieldName = 'PDS Group Cost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 87
        end
        object tvProductsMaterialRiskPremium: TcxGridDBColumn
          DataBinding.FieldName = 'Material Risk Premium Cost (Sqft)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
        object tvProductsCounterLaborCostSqFt: TcxGridDBColumn
          DataBinding.FieldName = 'Counter Labor Cost (SqFt)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 98
        end
        object tvProductsTotalCounterLaborCostSqFt: TcxGridDBColumn
          DataBinding.FieldName = 'Total Counter Labor Cost (SqFt)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvProductsWallLaborCostSqFt: TcxGridDBColumn
          DataBinding.FieldName = 'Wall Labor Cost (SqFt)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvProductsMaterialGroupCostSqFt: TcxGridDBColumn
          DataBinding.FieldName = 'Material Group Cost (SqFt)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvProductsTotalWallLaborCostSqFt: TcxGridDBColumn
          DataBinding.FieldName = 'Total Wall Labor Cost (SqFt)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvProductsPartialSlabMatlCostSqFt: TcxGridDBColumn
          DataBinding.FieldName = 'Partial Slab Matl Cost (SqFt)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvProductsPDSCounterGroupCostSqFt: TcxGridDBColumn
          DataBinding.FieldName = 'PDS Counter Group Cost (SqFt)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvProductsPDSWallGroupCostSqFt: TcxGridDBColumn
          DataBinding.FieldName = 'PDS Wall Group Cost (SqFt)'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
      end
      object lvProducts: TcxGridLevel
        GridView = tvProducts
      end
    end
  end
  object qryProducts: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT S.ID AS SKUID'
      #9',MT.Description AS [Product Type]'
      
        #9',ISNULL(P.ProductName, '#39#39') + '#39' - '#39' + ISNULL(FT.Description, '#39#39')' +
        ' + '#39' ('#39' + ISNULL(S.Thickness, '#39#39') + '#39')'#39' AS Description'
      #9',V.CompanyName AS Vendor'
      #9',S.Length AS [Slab Size (Width)]'
      #9',S.Width AS [Slab Size (Height)]'
      #9',CL.SQFTCost AS [Material Cost (Sqft)]'
      #9',(CL.SQFTCost * M.Tax/100) AS [Material Tax Markup (Sqft)]'
      
        #9',(CL.SQFTCost * M.Delivery/100) AS [Material Delivery Markup (S' +
        'qft)]'
      #9',ISNULL(CL.SQFTCost, 0) + ISNULL(CL.SQFTCost, 0) * ('
      #9#9'ISNULL(('
      #9#9#9#9'SELECT TOP (1) Tax'
      #9#9#9#9'FROM dbo.CPBidMarkups'
      #9#9#9#9'), 0) + ISNULL(('
      #9#9#9#9'SELECT TOP (1) Delivery'
      #9#9#9#9'FROM dbo.CPBidMarkups AS CPBidMarkups_1'
      #9#9#9#9'), 0)'
      #9#9') / 100 AS [Total Material Cost (Sqft)]'
      #9',S.WasteFactor AS [Standard Waste]'
      #9',(ISNULL(CL.SQFTCost, 0) + '
      #9#9'(ISNULL(CL.SQFTCost, 0) * (ISNULL(M.Tax, 0) / 100)) + '
      
        #9#9'(ISNULL(CL.SQFTCost, 0) * (ISNULL(M.Delivery, 0) / 100))) * IS' +
        'NULL(S.WasteFactor, 0) AS [Partial Slab Matl Cost (SqFt)]'
      #9',PG.Description AS [PDS Price Group]'
      #9',CASE '
      #9#9'WHEN ISNULL(CL.SQFTCost, 0) < ISNULL(('
      #9#9#9#9#9'SELECT TOP 1 RiskThreshold'
      #9#9#9#9#9'FROM CPBidMarkups'
      #9#9#9#9#9'), 0)'
      #9#9#9'THEN ISNULL(LC.BaseCost, 0)'
      #9#9'ELSE ('
      #9#9#9#9'ISNULL(CL.SQFTCost, 0) * ('
      #9#9#9#9#9'ISNULL(('
      #9#9#9#9#9#9#9'SELECT TOP 1 MaterialRiskPremium'
      #9#9#9#9#9#9#9'FROM CPBidMarkups'
      #9#9#9#9#9#9#9'), 0) / 100'
      #9#9#9#9#9')'
      #9#9#9#9') + ISNULL(LC.BaseCost, 0)'
      #9#9'END AS [Total Counter Labor Cost (SqFt)]'
      #9',CASE '
      #9#9'WHEN ISNULL(CL.SQFTCost, 0) < ISNULL(('
      #9#9#9#9#9'SELECT TOP 1 RiskThreshold'
      #9#9#9#9#9'FROM CPBidMarkups'
      #9#9#9#9#9'), 0)'
      #9#9#9'THEN ISNULL(LC.WallCost, 0)'
      #9#9'ELSE ('
      #9#9#9#9'ISNULL(CL.SQFTCost, 0) * ('
      #9#9#9#9#9'ISNULL(('
      #9#9#9#9#9#9#9'SELECT TOP 1 MaterialRiskPremium'
      #9#9#9#9#9#9#9'FROM CPBidMarkups'
      #9#9#9#9#9#9#9'), 0) / 100'
      #9#9#9#9#9')'
      #9#9#9#9') + ISNULL(LC.WallCost, 0)'
      #9#9'END AS [Total Wall Labor Cost (SqFt)]'
      #9',PG.Cost AS [Material Group Cost (SqFt)]'
      #9',M.Tax'
      #9',M.Delivery'
      #9',PG.CounterTotalCost AS [PDS Counter Group Cost (SqFt)]'
      #9',PG.WallTotalCost AS [PDS Wall Group Cost (SqFt)] '
      #9',LC.BaseCost AS [Counter Labor Cost (Sqft)]'
      #9',LC.WallCost AS [Wall Labor Cost (Sqft)]'
      
        #9',CASE WHEN ISNULL(CL.SQFTCost, 0) >= M.RiskThreshold THEN (CL.S' +
        'QFTCost * M.MaterialRiskPremium/100) ELSE 0 END AS [Material Ris' +
        'k Premium Cost (Sqft)]'
      ' '#9',PG.Cost AS [PDS Group Cost]'
      'FROM dbo.CPSKUs AS S'
      'INNER JOIN dbo.CPProducts AS P ON P.ID = S.ProductID'
      'INNER JOIN dbo.CPMaterialTypes AS MT ON MT.ID = P.MaterialTypeID'
      'INNER JOIN dbo.CPFinishTypes AS FT ON FT.ID = S.FinishID'
      'INNER JOIN dbo.Vendor AS V ON V.VendorID = P.VendorID'
      
        'LEFT OUTER JOIN dbo.CPPricingGroup AS PG ON PG.ID = P.PricingGro' +
        'upID'
      
        'LEFT OUTER JOIN dbo.CPLaborCosts AS LC ON LC.MaterialTypeID = P.' +
        'MaterialTypeID'
      'LEFT OUTER JOIN ('
      #9'SELECT ID'
      #9#9',SKUID'
      #9#9',SlabCost'
      #9#9',SQFTCost'
      #9#9',ExpireDate'
      #9#9',EffectiveDate'
      #9#9',Comments'
      #9#9',LoggedBy'
      #9#9',LoggedDate'
      #9'FROM dbo.CPSKUCosts AS CL1'
      #9'WHERE ('
      #9#9#9'ID = ('
      #9#9#9#9'SELECT MAX(ID) AS Expr1'
      #9#9#9#9'FROM dbo.CPSKUCosts AS CL2'
      #9#9#9#9'WHERE (CL1.SKUID = SKUID)'
      
        #9#9#9#9#9'AND (ISNULL(CONVERT(VARCHAR(10), EffectiveDate, 120), CONVE' +
        'RT(VARCHAR(10), GETDATE(), 120)) <= CONVERT(VARCHAR(10), GETDATE' +
        '(), 120))'
      #9#9#9#9')'
      #9#9#9')'
      #9') AS CL ON S.ID = CL.SKUID'
      'CROSS JOIN CPBidMarkups M'
      ''
      '')
    Left = 640
    Top = 233
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 640
    Top = 289
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 464
    Top = 12
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdProducts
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
        'Products View')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45322.491403472220000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 272
    Top = 233
  end
end
