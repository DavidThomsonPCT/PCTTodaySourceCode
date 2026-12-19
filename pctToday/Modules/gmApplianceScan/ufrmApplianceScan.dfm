object frmApplianceScan: TfrmApplianceScan
  Left = 0
  Top = 0
  Caption = 'Appliance Scan In/Out'
  ClientHeight = 534
  ClientWidth = 1389
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1389
    Height = 58
    Align = alTop
    Buttons = []
    Caption = 'Appliance Scan In'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 28
      Width = 39
      Height = 13
      Alignment = taRightJustify
      Caption = 'Barcode'
    end
    object lbItemInNotFound: TLabel
      Left = 231
      Top = 28
      Width = 98
      Height = 16
      Caption = 'Item not Found'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object lbItemOutNotFound: TLabel
      Left = 527
      Top = 28
      Width = 98
      Height = 16
      Caption = 'Item not Found'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object edtScanIn: TcxCurrencyEdit
      Left = 69
      Top = 25
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 0
      TextHint = 'Scan PO Item Barcode'
      OnKeyDown = edtScanInKeyDown
      Width = 148
    end
    object edtScanOut: TcxCurrencyEdit
      Left = 365
      Top = 25
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 1
      TextHint = 'Scan PO Item Barcode'
      OnKeyDown = edtScanOutKeyDown
      Width = 148
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 58
    Width = 1389
    Height = 476
    Align = alClient
    Buttons = []
    Caption = 'Appliance PO'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdPO: TcxGrid
      Left = 1
      Top = 24
      Width = 1381
      Height = 445
      Align = alClient
      TabOrder = 0
      object tvPO: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvPOEditing
        DataController.DataSource = dsAppliancePO
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPOID
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvPOOrderQuantity
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebForFocusedRecord
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceScan.styOdd
        OnCustomDrawColumnHeader = tvPOCustomDrawColumnHeader
        object tvPOID: TcxGridDBColumn
          Caption = 'ID / Barcode'
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNumPart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOPONum: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PO_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOBrand: TcxGridDBColumn
          DataBinding.FieldName = 'Brand'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvPOOrderQuantity: TcxGridDBColumn
          Caption = 'Order Qty'
          DataBinding.FieldName = 'OrderQuantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvPOModelNumber: TcxGridDBColumn
          Caption = 'Model'
          DataBinding.FieldName = 'ModelNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 169
        end
        object tvPOPartDescription: TcxGridDBColumn
          Caption = 'Description'
          DataBinding.FieldName = 'PartDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 253
        end
        object tvPOScanInDate: TcxGridDBColumn
          Caption = 'Scan In Date'
          DataBinding.FieldName = 'ScanInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPOScanInBy: TcxGridDBColumn
          Caption = 'Scan In By'
          DataBinding.FieldName = 'ScanInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOLocationIn: TcxGridDBColumn
          Caption = 'Location In'
          DataBinding.FieldName = 'LocationIn'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOScanOutBy: TcxGridDBColumn
          Caption = ' Scan Out By'
          DataBinding.FieldName = 'ScanOutBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOScanOutDate: TcxGridDBColumn
          Caption = 'Scan Out Date'
          DataBinding.FieldName = 'ScanOutDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPOtvPOLocationOut: TcxGridDBColumn
          Caption = 'Location Out'
          DataBinding.FieldName = 'LocationOut'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOClearScanIn: TcxGridDBColumn
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Clear Scan In'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvPOClearScanInfoPropertiesButtonClick
          Width = 85
        end
        object tvPOClearScanOut: TcxGridDBColumn
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Clear Scan Out'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvPOClearScanOutPropertiesButtonClick
          Width = 85
        end
      end
      object lvPO: TcxGridLevel
        GridView = tvPO
      end
    end
  end
  object qryAppliancePO: TFDQuery
    Connection = dmApplianceScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'D.ID'
      #9',D.Brand'
      #9',D.OrderQuantity'
      #9',D.ModelNumber'
      #9',D.PartDescription'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',D.ScanInBy'
      #9',CONVERT(VARCHAR(20),D.ScanInDate,22) AS ScanInDate'
      #9',D.LocationIn'
      #9',D.ScanOutBy'
      #9',CONVERT(VARCHAR(20),D.ScanOutDate,22) AS ScanOutDate'
      #9',D.LocationOut'
      #9',H.PO_Num '
      'FROM _MTO_PurchaseOrders_Items D'
      #9'INNER JOIN _MTO_PurchaseOrders H ON H.PO_Num = D.PO_Num'
      #9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'
      'WHERE H.PO_Num = :PONum')
    Left = 240
    Top = 223
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 85316
      end>
  end
  object dsAppliancePO: TDataSource
    DataSet = qryAppliancePO
    Left = 240
    Top = 279
  end
  object updClearScanIn: TFDCommand
    Connection = dmApplianceScan.conMPCS
    CommandText.Strings = (
      'UPDATE _MTO_PurchaseOrders_Items '
      #9'SET ScanInBy = NULL, ScanInDate = NULL, LocationIn = NULL'
      'WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 496
    Top = 194
  end
  object qryItemFound: TFDQuery
    Connection = dmApplianceScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT D.ID, H.PO_Num'
      'FROM _MTO_PurchaseOrders_Items D'
      #9'INNER JOIN _MTO_PurchaseOrders H ON H.PO_Num = D.PO_Num'
      #9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'
      'WHERE D.ID = :ID')
    Left = 688
    Top = 218
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 66
      end>
  end
  object updClearScanOut: TFDCommand
    Connection = dmApplianceScan.conMPCS
    CommandText.Strings = (
      'UPDATE _MTO_PurchaseOrders_Items '
      #9'SET ScanOutBy = NULL, ScanOutDate = NULL, LocationOut = NULL'
      'WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 496
    Top = 250
  end
end
