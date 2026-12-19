object frmNewEdgebandingItem: TfrmNewEdgebandingItem
  Left = 0
  Top = 0
  Caption = 'Create New Edgebanding MTO Item'
  ClientHeight = 221
  ClientWidth = 591
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object v: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 591
    Height = 221
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'New Edgebanding Item'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 33
      Top = 34
      Width = 73
      Height = 15
      Alignment = taRightJustify
      Caption = 'Material Class'
    end
    object Label2: TLabel
      Left = 75
      Top = 63
      Width = 31
      Height = 15
      Alignment = taRightJustify
      Caption = 'Part #'
    end
    object Label3: TLabel
      Left = 87
      Top = 121
      Width = 19
      Height = 15
      Alignment = taRightJustify
      Caption = 'Qty'
    end
    object Label4: TLabel
      Left = 22
      Top = 92
      Width = 84
      Height = 15
      Alignment = taRightJustify
      Caption = 'Part Description'
    end
    object Label5: TLabel
      Left = 63
      Top = 150
      Width = 43
      Height = 15
      Alignment = taRightJustify
      Caption = 'Barcode'
    end
    object cbMaterialClassID: TcxDBLookupComboBox
      Left = 112
      Top = 31
      DataBinding.DataField = 'MaterialClassID'
      DataBinding.DataSource = dsMTOOrder
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMaterialClasses
      TabOrder = 0
      Width = 210
    end
    object edtPartNum: TcxDBTextEdit
      Left = 112
      Top = 60
      DataBinding.DataField = 'PartNum'
      DataBinding.DataSource = dsMTOOrder
      TabOrder = 1
      Width = 210
    end
    object edtPartDescription: TcxDBTextEdit
      Left = 112
      Top = 89
      DataBinding.DataField = 'PartDescription'
      DataBinding.DataSource = dsMTOOrder
      TabOrder = 2
      Width = 450
    end
    object edtQty: TcxDBCurrencyEdit
      Left = 112
      Top = 118
      DataBinding.DataField = 'Qty'
      DataBinding.DataSource = dsMTOOrder
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 3
      Width = 95
    end
    object btnCreateItem: TButton
      Left = 112
      Top = 176
      Width = 210
      Height = 25
      Caption = 'Print Label'
      TabOrder = 4
      OnClick = btnCreateItemClick
    end
    object edtBarcode: TcxDBCurrencyEdit
      Left = 112
      Top = 147
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsMTOOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 95
    end
  end
  object qryMaterialClasses: TFDQuery
    Connection = dmEdgeBandingItemsToGet.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM MTO_Material_Class'
      'ORDER BY Description')
    Left = 280
    Top = 96
  end
  object dsMaterialClasses: TDataSource
    DataSet = qryMaterialClasses
    Left = 320
    Top = 96
  end
  object datMTOOrder: TFDQuery
    AfterPost = datMTOOrderAfterPost
    OnNewRecord = datMTOOrderNewRecord
    Connection = dmEdgeBandingItemsToGet.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',MTO_ID'
      #9',MaterialClassID'
      #9',PartNum'
      #9',PartDescription'
      #9',Qty'
      #9',PONum'
      #9',Room_Cabinets'
      #9',Expected_Date'
      #9',Order_LoggedInDate'
      #9',Order_LoggedInBy'
      #9',Order_Date'
      #9',Order_By'
      #9',Received_Date'
      #9',Received_By'
      #9',NULL AS JobNumPart'
      #9',NULL AS prtWONum'
      'FROM MTO_Orders'
      'WHERE MTO_ID = :MTOID AND ID = :ID')
    Left = 424
    Top = 128
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 32803
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 107056
      end>
  end
  object qryGetMTOID: TFDQuery
    Connection = dmEdgeBandingItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP 1 ID AS MTOID'
      'FROM MTO'
      'WHERE JobID = 368767'
      'ORDER BY ID DESC ')
    Left = 360
    Top = 160
  end
  object frxMTOLabels: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43486.629033159700000000
    ReportOptions.LastChange = 46115.301147986100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 376
    Top = 33
    Datasets = <
      item
        DataSet = frxLabels
        DataSetName = 'frxLabels'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 101.600000000000000000
      PaperHeight = 16.002000000000000000
      PaperSize = 256
      RightMargin = 2.540000000000000000
      TopMargin = 2.540000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 139.162204720000000000
        Top = 19.200000000000000000
        Width = 374.400241800000000000
        DataSet = frxLabels
        DataSetName = 'frxLabels'
        RowCount = 0
        object BarCode1: TfrxBarCodeView
          AllowVectorExport = True
          Left = 269.400000000000000000
          Top = -5.600000000000000000
          Width = 92.000000000000000000
          Height = 28.800000000000000000
          BarType = bcCode39
          Expression = '<frxLabels."ID">'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          ColorBar = clBlack
          BarcodeText.TextSettings.BarTextPos = btpBottom
          BarcodeText.SupSettings.BarTextPos = btpTop
        end
        object MTOOrdersPONum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 69.320000000000000000
          Top = -6.000000000000000000
          Width = 67.200000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            ' [frxLabels."PONum"]')
          ParentFont = False
          WordWrap = False
        end
        object MTOOrdersExpected_Date: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 137.200000000000000000
          Top = -6.000000000000000000
          Width = 57.600000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          DisplayFormat.FormatStr = 'mm/dd/yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."Expected_Date"]')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 137.000000000000000000
          Top = -6.000000000000000000
          Height = 14.400000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 187.800000000000000000
          Top = -6.000000000000000000
          Width = 25.920000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Qty:')
          ParentFont = False
        end
        object MTOOrdersPartNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 39.120000000000000000
          Top = 5.200000000000000000
          Width = 201.600000000000000000
          Height = 33.600000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."PartNum"]')
          ParentFont = False
          WordWrap = False
        end
        object MTOOrdersJobNumPart: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.720000000000000000
          Top = -6.000000000000000000
          Width = 57.600000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."JobNumPart"]')
          ParentFont = False
          WordWrap = False
        end
        object MTOOrdersPartDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 0.720000000000000000
          Top = 27.400000000000000000
          Width = 256.025170000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."PartDescription"]')
          ParentFont = False
          WordWrap = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 187.600000000000000000
          Top = -6.000000000000000000
          Height = 14.400000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object MTOOrdersRoom_Cabinets: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Top = 10.200000000000000000
          Width = 38.400000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."Room_Cabinets"]')
          ParentFont = False
        end
        object MTOOrdersQty: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 213.200000000000000000
          Top = -6.000000000000000000
          Width = 38.400000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."Qty"]')
          ParentFont = False
        end
        object MemofrxLabelsID: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 288.800000000000000000
          Top = 25.800000000000000000
          Width = 96.000000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ID'
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."ID"]')
          ParentFont = False
        end
      end
    end
  end
  object frxBarCodeObject1: TfrxBarCodeObject
    Left = 440
    Top = 33
  end
  object dsMTOOrder: TDataSource
    DataSet = datMTOOrder
    Left = 520
    Top = 128
  end
  object frxLabels: TfrxDBDataset
    UserName = 'frxLabels'
    CloseDataSource = False
    DataSource = dsMTOOrder
    BCDToCurrency = False
    DataSetOptions = []
    Left = 496
    Top = 33
    FieldDefs = <
      item
        FieldName = 'ID'
      end
      item
        FieldName = 'MTO_ID'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'MaterialClassID'
      end
      item
        FieldName = 'PartNum'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'PartDescription'
        FieldType = fftString
        Size = 500
      end
      item
        FieldName = 'Qty'
      end
      item
        FieldName = 'PONum'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'Room_Cabinets'
        FieldType = fftString
        Size = 150
      end
      item
        FieldName = 'Expected_Date'
      end
      item
        FieldName = 'Order_LoggedInDate'
      end
      item
        FieldName = 'Order_LoggedInBy'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'Order_Date'
      end
      item
        FieldName = 'Order_By'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'Received_Date'
      end
      item
        FieldName = 'Received_By'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'JobNumPart'
      end
      item
        FieldName = 'prtWONum'
      end>
  end
end
