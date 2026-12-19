object frmAssignPOtoWorkorder: TfrmAssignPOtoWorkorder
  Left = 0
  Top = 0
  Caption = 'Assign PO to Workorder'
  ClientHeight = 470
  ClientWidth = 1323
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object pnlPurchaseOrders: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1323
    Height = 429
    Align = alClient
    Buttons = []
    Caption = 'Purchase Orders'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 96
    ExplicitWidth = 1345
    ExplicitHeight = 353
    object grdPOList: TcxGrid
      Left = 1
      Top = 24
      Width = 1315
      Height = 398
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 265
      ExplicitWidth = 1611
      ExplicitHeight = 439
      object tvPOList: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsPOList
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'PO_Num'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOperations.styOddRow
        object tvPOListPO_Num: TcxGridDBColumn
          Caption = 'PO ID'
          DataBinding.FieldName = 'PO_Num'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOListPONumMain: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PONumMain'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOListSplitNumber: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.FieldName = 'SplitNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPOListSplitCount: TcxGridDBColumn
          Caption = 'Split Count'
          DataBinding.FieldName = 'SplitCount'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOListDate_Issued: TcxGridDBColumn
          Caption = 'Issued Date'
          DataBinding.FieldName = 'Date_Issued'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOListIssued_By: TcxGridDBColumn
          Caption = 'Issued By'
          DataBinding.FieldName = 'Issued_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOListPOType: TcxGridDBColumn
          Caption = 'PO Type'
          DataBinding.FieldName = 'POType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOListJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOListVendorID: TcxGridDBColumn
          Caption = 'Vendor ID'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOListVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPOListDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvPOListJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOListPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPOListProductLineID: TcxGridDBColumn
          Caption = 'Product Line ID'
          DataBinding.FieldName = 'ProductLineID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOListProductLine: TcxGridDBColumn
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPOListAmount: TcxGridDBColumn
          DataBinding.FieldName = 'Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPOListOrderReference: TcxGridDBColumn
          Caption = 'Order Ref.'
          DataBinding.FieldName = 'OrderReference'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPOListInHouseLabor: TcxGridDBColumn
          Caption = 'In House Labor'
          DataBinding.FieldName = 'InHouseLabor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPOListStage: TcxGridDBColumn
          Caption = 'PO Stage'
          DataBinding.FieldName = 'Stage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvPOListPOStageDate: TcxGridDBColumn
          Caption = 'PO Stage Date'
          DataBinding.FieldName = 'POStageDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOListInstallCompleted: TcxGridDBColumn
          Caption = 'Install Completed'
          DataBinding.FieldName = 'InstallCompleted'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOListProductStage: TcxGridDBColumn
          Caption = 'Product Stage'
          DataBinding.FieldName = 'ProductStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvPOListProductStageDate: TcxGridDBColumn
          Caption = 'Product Stage Date'
          DataBinding.FieldName = 'ProductStageDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOListCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOListCancelledBy: TcxGridDBColumn
          DataBinding.FieldName = 'CancelledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOListAccruedDate: TcxGridDBColumn
          Caption = 'Accrued Date'
          DataBinding.FieldName = 'AccruedDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOListAssign: TcxGridDBColumn
          Caption = 'Assign To WO'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Caption = 'Assign to WO'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvPOList: TcxGridLevel
        GridView = tvPOList
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1323
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 1325
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOperations.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object btnResetFrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFrid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
    object btnAddPO: TButton
      Left = 326
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Add PO'
      TabOrder = 1
    end
  end
  object qryPOList: TFDQuery
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT PO_Num, MAX(SplitNumbEr) FROM _MTO_PurchaseOrders WHERE S' +
        'plitNumber > 1 GROUP BY PO_Num'
      ''
      'SELECT '
      #9'PO.PO_Num'
      #9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'
      #9',PO.SplitNumber'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      #9',CONVERT(VARCHAR(8),PO.Date_Issued,1) AS Date_Issued'
      #9',PO.Issued_By'
      #9',PO.JobID'
      #9',PO.VendorID'
      #9',Vendor'
      #9',PO.Description'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',PL.ProductLine'
      #9',PO.Amount'
      #9',PO.OrderReference'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN '#39'Labor'#39' ELSE '#39'Material'#39 +
        ' END AS POType'
      
        #9',CASE WHEN ISNULL(UN.InHouseLabor,0) = 1 THEN '#39'Yes'#39' ELSE '#39'No'#39' E' +
        'ND AS InHouseLabor'
      #9',PO.Stage AS POStage'
      #9',CONVERT(VARCHAR(8),PO.StageDate,1) AS POStageDate'
      
        #9',CONVERT(VARCHAR(8),CommittedDeliveryDate,1) AS CommittedDelive' +
        'ryDate'
      #9',ShippedDate'
      #9',CONVERT(VARCHAR(8),InstallCompleted,1) AS InstallCompleted'
      #9',UN.ProductStage'
      #9',CONVERT(VARCHAR(8),UN.ProductStageDate,1) AS ProductStageDate'
      #9',CONVERT(VARCHAR(8),PO.CancelledDate,1) AS CancelledDate'
      #9',PO.CancelledBy'
      #9',PO.CancelledReason'
      #9',PO.CompleteBy'
      #9',CONVERT(VARCHAR(8),PO.CompleteDate,1) AS CompleteDate'
      #9',PO.ProductLineID'
      #9',CONVERT(VARCHAR(8),PO.CostDate,1) AS AccruedDate'
      'FROM _MTO_PurchaseOrders PO'
      'LEFT OUTER JOIN @TABLE T ON T.PONum = PO.PO_Num'
      'LEFT OUTER JOIN ('
      #9'SELECT PC.ID AS JobID'
      #9#9',PC.Committed_Delivery_Date AS CommittedDeliveryDate'
      #9#9',PC.Shipped AS ShippedDate'
      #9#9',PC.InstallScorecardDate AS InstallCompleted'
      #9#9',PC.Sales_Initial AS ProductSalesRep'
      #9#9',1 AS ProductlineID'
      #9#9',NULL AS InHouseLabor'
      #9#9',S.CabinetJobStage AS ProductStage'
      #9#9',S.CabinetJobStageDate AS ProductStageDate'
      #9'FROM dbo.PCJobData AS PC'
      #9'INNER JOIN dbo.vCabinetStage AS S ON S.ID = PC.ID'
      #9
      #9'UNION ALL'
      #9
      #9'SELECT AJ.JobID'
      #9#9',AJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9',AJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9',AJ.InstallInspected_Complete AS InstallCompleted'
      #9#9',AJ.SalesRep AS ProductSalesRep'
      #9#9',2 AS ProductLineID'
      #9#9',AJ.InHouseLabor'
      #9#9',S.ApplianceStage AS Stage'
      #9#9',S.ApplianceStageDate AS StageDate'
      #9'FROM dbo.Appliance_Jobs AS AJ'
      #9'INNER JOIN dbo.vApplianceStage AS S ON S.ID = AJ.ID'
      #9
      #9'UNION ALL'
      #9
      #9'SELECT CJ.JobID'
      #9#9',CJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9',CJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9',CJ.InstallInspected_Complete AS InstallCompleted'
      #9#9',CJ.SalesRep AS ProductSalesRep'
      #9#9',3 AS ProductLineID'
      #9#9',CJ.InHouseLabor'
      #9#9',S.CounterTopStage AS Stage'
      #9#9',S.CounterTopStageDate AS StageDate'
      #9'FROM dbo.CounterTop_Jobs AS CJ'
      #9'INNER JOIN dbo.vCounterTopStage AS S ON S.ID = CJ.ID'
      #9
      #9'UNION ALL'
      #9
      #9'SELECT FJ.JobID'
      #9#9',FJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9',FJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9',FJ.InstallInspected_Complete AS InstallCompleted'
      #9#9',FJ.SalesRep AS ProductSalesRep'
      #9#9',4 AS ProductLineID'
      #9#9',FJ.InHouseLabor'
      #9#9',S.FloorStage AS Stage'
      #9#9',S.FloorStageDate AS StageDate'
      #9'FROM dbo.Floor_Jobs AS FJ'
      #9'INNER JOIN dbo.vFloorStage AS S ON S.ID = FJ.ID'
      #9
      #9'UNION ALL'
      #9
      #9'SELECT TJ.JobID'
      #9#9',TJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9',TJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9',TJ.InstallInspected_Complete AS InstallCompleted'
      #9#9',TJ.SalesRep AS ProductSalesRep'
      #9#9',5 AS ProductLineID'
      #9#9',TJ.InHouseLabor'
      #9#9',S.TileStage AS Stage'
      #9#9',S.TileStageDate AS StageDate'
      #9'FROM dbo.Tile_Jobs AS TJ'
      #9'INNER JOIN dbo.vTileStage AS S ON S.ID = TJ.ID'
      #9
      #9'UNION ALL'
      #9
      #9'SELECT TJ.JobID'
      #9#9',TJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9',TJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9',TJ.InstallInspected_Complete AS InstallCompleted'
      #9#9',TJ.SalesRep AS ProductSalesRep'
      #9#9',6 AS ProductLineID'
      #9#9',TJ.InHouseLabor'
      #9#9',S.WoodStage AS Stage'
      #9#9',S.WoodStageDate AS StageDate'
      #9'FROM dbo.Wood_Jobs AS TJ'
      #9'INNER JOIN dbo.vWoodStage AS S ON S.ID = TJ.ID'
      #9
      #9'UNION ALL'
      #9
      #9'SELECT TJ.JobID'
      #9#9',TJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9',TJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9',TJ.InstallInspected_Complete AS InstallCompleted'
      #9#9',TJ.SalesRep AS ProductSalesRep'
      #9#9',7 AS ProductLineID'
      #9#9',TJ.InHouseLabor'
      #9#9',S.CarpetStage AS Stage'
      #9#9',S.CarpetStageDate AS StageDate'
      #9'FROM dbo.Carpet_Jobs AS TJ'
      #9'INNER JOIN dbo.vCarpetStage AS S ON S.ID = TJ.ID'
      #9
      #9'UNION ALL'
      #9
      #9'SELECT DJ.JobID'
      #9#9',DJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9',DJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9',DJ.InstallInspected_Complete AS InstallCompleted'
      #9#9',DJ.SalesRep AS ProductSalesRep'
      #9#9',9 AS ProductLineID'
      #9#9',DJ.InHouseLabor'
      #9#9',S.DesignStage AS Stage'
      #9#9',S.DesignStageDate AS StageDate'
      #9'FROM dbo.Design_Jobs AS DJ'
      #9'INNER JOIN dbo.vDesignStage AS S ON S.ID = DJ.ID'
      #9
      #9'UNION ALL'
      #9
      #9'SELECT DJ.JobID'
      #9#9',DJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9',DJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9',DJ.InstallInspected_Complete AS InstallCompleted'
      #9#9',DJ.SalesRep AS ProductSalesRep'
      #9#9',8 AS ProductLineID'
      #9#9',DJ.InHouseLabor'
      #9#9',S.WindowStage AS Stage'
      #9#9',S.WindowStageDate AS StageDate'
      #9'FROM dbo.Window_Jobs AS DJ'
      #9'INNER JOIN dbo.vWindowStage AS S ON S.ID = DJ.ID'
      #9') AS UN ON PO.JobID = UN.JobID'
      #9'AND COALESCE(PO.ProductLineID, 1) = UN.ProductlineID'
      'LEFT OUTER JOIN dbo.PCJobData AS JD ON PO.JobID = JD.ID'
      
        'LEFT OUTER JOIN dbo.ProductLine AS PL ON PL.ID = PO.ProductLineI' +
        'D'
      'WHERE PO.JobID = 407500')
    Left = 168
    Top = 288
  end
  object dsPOList: TDataSource
    DataSet = qryPOList
    Left = 200
    Top = 288
  end
end
