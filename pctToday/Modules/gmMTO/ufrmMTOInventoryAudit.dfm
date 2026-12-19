object frmMTOInventoryAudit: TfrmMTOInventoryAudit
  Left = 0
  Top = 0
  Caption = 'MTO Inventory Audit'
  ClientHeight = 811
  ClientWidth = 1364
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1364
    Height = 40
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 448
      Height = 38
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmMTO.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapse'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object btnExpand: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpand'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object ToolButton3: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 172
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton1: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 219
        Top = 0
        Caption = 'ToolButton4'
        ImageIndex = 20
        OnClick = ToolButton4Click
      end
      object ToolButton2: TToolButton
        Left = 258
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object grdAudit: TcxGrid
    Left = 0
    Top = 40
    Width = 1364
    Height = 771
    Align = alClient
    TabOrder = 1
    object tvAudit: TcxGridDBTableView
      OnDblClick = tvAuditDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvAuditEditing
      DataController.DataSource = dsAudit
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ItemID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAuditJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvAuditOrderedQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvAuditRemainingQty
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMTO.styOddRow
      OnCustomDrawColumnHeader = tvAuditCustomDrawColumnHeader
      object tvAuditItemID: TcxGridDBColumn
        Caption = 'Barcode'
        DataBinding.FieldName = 'ItemID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAuditJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAuditJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAuditPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvAuditWONumber: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WONumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAuditMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAuditClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed by Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAuditMTONumber: TcxGridDBColumn
        Caption = 'MTO#'
        DataBinding.FieldName = 'MTONumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAuditPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAuditPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvAuditManuf: TcxGridDBColumn
        Caption = 'Manufacturer'
        DataBinding.FieldName = 'Manuf'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvAuditDist: TcxGridDBColumn
        Caption = 'Distributor'
        DataBinding.FieldName = 'Dist'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvAuditOrder_Date: TcxGridDBColumn
        Caption = 'Order Date'
        DataBinding.FieldName = 'Order_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAuditOrderedQty: TcxGridDBColumn
        Caption = 'Ordered Qty'
        DataBinding.FieldName = 'OrderedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAuditRemainingQty: TcxGridDBColumn
        DataBinding.FieldName = 'RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAuditLocationCode: TcxGridDBColumn
        Caption = 'Location Code'
        DataBinding.FieldName = 'LocationCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAuditPutQty: TcxGridDBColumn
        Caption = 'Put Qty'
        DataBinding.FieldName = 'PutQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvAuditGetQty: TcxGridDBColumn
        Caption = 'Get Qty'
        DataBinding.FieldName = 'GetQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvAuditShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvAudit: TcxGridLevel
      GridView = tvAudit
    end
  end
  object qryAudit: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        '--SELECT PutGetMove, COUNT(*) FROM MTO_Location_Audit GROUP BY P' +
        'utGetMove'
      ''
      
        '--SELECT ItemID, COUNT(PutGetMove) FROM MTO_Location_Audit GROUP' +
        ' BY ItemID'
      ''
      '--SELECT * FROM MTO_Location_Audit WHERE Item'
      ''
      'SELECT P.ItemID'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',P.LocationCode'
      #9',SUM(MO.Qty) AS OrderedQty'
      #9',SUM(P.Qty) AS PutQty'
      #9',SUM(ABS(G.Qty)) AS GetQty'
      #9',SUM(P.Qty) + SUM(G.Qty) AS RemainingQty'
      #9',JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Mfg_Start'
      #9',JD.Shipped'
      #9',JD.Closed_by_Mfg'
      #9',MO.Order_Date'
      #9',M.ID AS MTONumber'
      
        #9',CASE WHEN LEN(M.wonum) = 0 THEN NULL ELSE M.wonum END AS WONum' +
        'ber'
      #9',MO.Manuf'
      #9',MO.Dist'
      'FROM vMTOLocationAuditPut P'
      
        #9'LEFT OUTER JOIN vMTOLocationAuditGet G ON P.ItemID = G.ItemID A' +
        'ND P.LocationCode = G.LocationCode'
      #9'LEFT OUTER JOIN MTO_Orders MO ON MO.ID = P.ItemID'
      #9'LEFT OUTER JOIN MTO M ON M.ID = MO.MTO_ID'
      #9'LEFT OUTER JOIN PCJobData JD ON JD.ID = M.JobID'
      ' --  WHERE ABS(P.Qty) <> ABS(G.Qty)'
      'GROUP BY P.ItemID'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',P.LocationCode'
      #9',JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Mfg_Start'
      #9',JD.Shipped'
      #9',JD.Closed_by_Mfg'
      #9',MO.Order_Date'
      #9',M.ID'
      #9',M.wonum'
      #9',MO.Manuf'
      #9',MO.Dist'
      'HAVING SUM(ISNULL(P.Qty,0)) + SUM(ISNULL(G.Qty,0)) <> 0'
      #9'AND JD.Closed_by_Mfg IS NOT NULL'
      '')
    Left = 232
    Top = 176
  end
  object dsAudit: TDataSource
    DataSet = qryAudit
    Left = 232
    Top = 232
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 392
    Top = 176
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdAudit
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
        'MTO Inventory Audit')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 512
    Top = 256
  end
end
