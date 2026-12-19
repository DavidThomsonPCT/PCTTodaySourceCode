object frmLocationHistory: TfrmLocationHistory
  Left = 0
  Top = 0
  Caption = 'Location History'
  ClientHeight = 587
  ClientWidth = 1409
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdHistory: TcxGrid
    Left = 0
    Top = 0
    Width = 1409
    Height = 587
    Align = alClient
    TabOrder = 0
    RootLevelOptions.DetailTabsPosition = dtpTop
    object tvLocations: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsLocations
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'LocationCode'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvLocationsLocationCode
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvLocationsLocationQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvLocationsOrderedQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvLocationsLocationCode
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvLocationsLocationQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvLocationsOrderedQty
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMTOItemScan.styOdd
      object tvLocationsLocationCode: TcxGridDBColumn
        Caption = 'Location Code'
        DataBinding.FieldName = 'LocationCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLocationsLocationQty: TcxGridDBColumn
        Caption = 'Location Qty'
        DataBinding.FieldName = 'LocationQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLocationsItemID: TcxGridDBColumn
        Caption = 'MTO#'
        DataBinding.FieldName = 'MTOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLocationsBarCode: TcxGridDBColumn
        Caption = 'BarCode/ ItemID'
        DataBinding.FieldName = 'BarCode'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLocationsJobNumPart: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvLocationsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvLocationsPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvLocationsPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvLocationsOrderedQty: TcxGridDBColumn
        Caption = 'Ordered Qty'
        DataBinding.FieldName = 'OrderedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLocationsUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLocationsManuf: TcxGridDBColumn
        DataBinding.FieldName = 'Manuf'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLocationsRoomCabNo: TcxGridDBColumn
        Caption = 'Room / Cab#'
        DataBinding.FieldName = 'RoomCabNo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLocationsWONum: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WONum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLocationsMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvLocationsShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvLocationsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delv. Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvAudit: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsAudit
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvAuditLocationCode
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvAuditQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAuditLocationCode
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvAuditQty
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMTOItemScan.styOdd
      object tvAuditID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAuditLocationCode: TcxGridDBColumn
        Caption = 'Location Code'
        DataBinding.FieldName = 'LocationCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAuditItemID: TcxGridDBColumn
        Caption = 'Barcode / ItemID'
        DataBinding.FieldName = 'ItemID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAuditQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAuditLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 154
      end
      object tvAuditLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAuditComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 622
      end
    end
    object lvLocations: TcxGridLevel
      Caption = 'Locations'
      GridView = tvLocations
    end
    object lvAudit: TcxGridLevel
      Caption = 'Audit'
      GridView = tvAudit
    end
  end
  object qryAudit: TFDQuery
    Connection = dmMTOItemScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9' LA.ID'
      #9',LA.LocationCode'
      #9',LA.ItemID'
      #9',LA.Qty'
      #9',LA.LoggedDate'
      #9',LA.LoggedBy'
      #9',LA.Comments'
      'FROM MTO_Location_Audit LA'
      'ORDER BY LA.LoggedDate DESC, LA.LocationCode'
      '')
    Left = 376
    Top = 288
  end
  object dsAudit: TDataSource
    DataSet = qryAudit
    Left = 376
    Top = 344
  end
  object qryLocations: TFDQuery
    Connection = dmMTOItemScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'L.LocationCode'
      #9',L.Qty AS LocationQty'
      #9',M.ID AS MTOID'
      #9',MO.ID AS BarCode'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',MO.Qty AS OrderedQty'
      #9',MO.UOM'
      #9',MO.Manuf'
      #9',MO.Room_Cabinets AS RoomCabNo'
      #9',M.WONum'
      #9',JD.Mfg_Start'
      #9',JD.Shipped'
      #9',JD.Job_Name'
      #9',JD.Committed_Delivery_Date'
      'FROM MTO_Location AS L'
      #9'LEFT OUTER JOIN dbo.MTO_Orders AS MO ON MO.ID = L.ItemID'
      #9'LEFT OUTER JOIN MTO M ON MO.MTO_ID = M.ID'
      #9'LEFT OUTER JOIN PCJobData JD ON JD.ID = M.JobID'
      '')
    Left = 544
    Top = 160
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 552
    Top = 216
  end
end
