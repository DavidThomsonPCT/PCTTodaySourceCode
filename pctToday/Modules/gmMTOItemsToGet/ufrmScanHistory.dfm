object frmScanHistory: TfrmScanHistory
  Left = 0
  Top = 0
  Caption = 'Scan History'
  ClientHeight = 608
  ClientWidth = 758
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 758
    Height = 105
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Item Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 695
    object Label6: TLabel
      Left = 127
      Top = 23
      Width = 86
      Height = 15
      Alignment = taRightJustify
      Caption = 'Part/SKU/Model'
      FocusControl = edtPartNum
    end
    object edtPartNum: TcxDBTextEdit
      Left = 127
      Top = 43
      AutoSize = False
      DataBinding.DataField = 'PartNum'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Height = 23
      Width = 275
    end
    object edtPartDescription: TcxDBTextEdit
      Left = 15
      Top = 72
      DataBinding.DataField = 'PartDescription'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 714
    end
    object cxLabel1: TcxLabel
      Left = 15
      Top = 21
      Caption = 'Item Barcode'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 89
    end
    object edtItemID: TcxDBTextEdit
      Left = 15
      Top = 43
      AutoSize = False
      DataBinding.DataField = 'BarCode'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Height = 23
      Width = 98
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 105
    Width = 758
    Height = 503
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Scan History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 24
    ExplicitTop = 135
    ExplicitWidth = 561
    ExplicitHeight = 290
    object grdHistory: TcxGrid
      Left = 1
      Top = 24
      Width = 750
      Height = 472
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 8
      ExplicitWidth = 673
      ExplicitHeight = 297
      object tvHistory: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvHistoryEditing
        DataController.DataSource = dsHistory
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvHistoryLocationCode
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvHistoryQty
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvHistoryLocationCode
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvHistoryQty
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMTOItemsToGet.styOddRow
        OnCustomDrawColumnHeader = tvHistoryCustomDrawColumnHeader
        object tvHistoryID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvHistoryItemID: TcxGridDBColumn
          Caption = 'Item / Barcode'
          DataBinding.FieldName = 'ItemID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvHistoryLocationCode: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvHistoryQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvHistoryLoggedDate: TcxGridDBColumn
          Caption = 'Scan Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 135
        end
        object tvHistoryLoggedBy: TcxGridDBColumn
          Caption = 'Scan By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvHistoryPutGetMove: TcxGridDBColumn
          Caption = 'Action'
          DataBinding.FieldName = 'PutGetMove'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvHistoryComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
      end
      object lvHistory: TcxGridLevel
        GridView = tvHistory
      end
    end
  end
  object qryItemInfo: TFDQuery
    Connection = dmMTOItemsToGet.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'M.ID AS MTOID'
      #9',MO.ID AS BarCode'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',MO.Qty'
      #9',MO.UOM'
      #9',MO.Manuf'
      #9',M.WONum'
      #9',MO.Room_Cabinets AS RoomCabNo'
      #9',MA.ArrivedQty AS QuantityReceived'
      
        #9',CASE WHEN ISNULL(MA.ArrivedQty,0) = 0 THEN 0 ELSE (MA.ArrivedQ' +
        'ty / MO.Qty) * 100 END AS PercComplete'
      #9',JD.Mfg_Start'
      #9',JD.Shipped'
      #9',JD.Job_Name'
      #9',JD.Committed_Delivery_Date'
      #9',L.LocationCode'
      ' '#9',L.Qty AS LocationQty'
      'FROM dbo.MTO AS M'
      #9'INNER JOIN dbo.MTO_Orders AS MO ON MO.MTO_ID = M.ID'
      #9'INNER JOIN PCJobData JD ON JD.ID = M.JobID'
      #9'LEFT OUTER JOIN MTO_Arrived MA ON MA.MTOOrderID = MO.ID'
      
        #9'LEFT OUTER JOIN MTO_Location L ON L.ItemID = MO.ID AND ISNULL(L' +
        '.Qty,0) > 0'
      'WHERE (MO.Parts_CancelledDate IS NULL)'
      #9'AND MO.ID = :ItemID')
    Left = 440
    Top = 32
    ParamData = <
      item
        Name = 'ITEMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryHistory: TFDQuery
    Connection = dmMTOItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '/****** Script for SelectTopNRows command from SSMS  ******/'
      'SELECT [ID]'
      '      ,[LocationCode]'
      '      ,[ItemID]'
      '      ,[Qty]'
      '      ,[LoggedDate]'
      '      ,[LoggedBy]'
      '      ,[Comments]'
      '      ,[PutGetMove]'
      '  FROM [mpcs].[dbo].[MTO_Location_Audit]'
      '  WHERE ItemID = :ItemID'
      '  ORDER BY ID DESC')
    Left = 408
    Top = 225
    ParamData = <
      item
        Name = 'ITEMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 96840
      end>
  end
  object dsItemInfo: TDataSource
    DataSet = qryItemInfo
    Left = 472
    Top = 32
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 440
    Top = 225
  end
end
