object frmCabinetPOQtys: TfrmCabinetPOQtys
  Left = 0
  Top = 0
  Caption = 'Cabinet PO Qtys'
  ClientHeight = 594
  ClientWidth = 856
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 856
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 858
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 856
    Height = 144
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 858
    object cxLabel1: TcxLabel
      Left = 106
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 138
    end
    object cxLabel2: TcxLabel
      Left = 81
      Top = 53
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 138
    end
    object cxLabel3: TcxLabel
      Left = 108
      Top = 82
      Caption = 'PO #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 138
    end
    object cxLabel4: TcxLabel
      Left = 97
      Top = 111
      Caption = 'Vendor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 138
    end
    object cxLabel5: TcxLabel
      Left = 500
      Top = 24
      Caption = 'PO Created Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 591
    end
    object cxLabel6: TcxLabel
      Left = 472
      Top = 53
      Caption = 'Order Requested Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 591
    end
    object cxLabel7: TcxLabel
      Left = 483
      Top = 82
      Caption = 'Order Requested By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 591
    end
    object edtJobNumPart: TcxDBTextEdit
      Left = 144
      Top = 23
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 100
    end
    object edtJobName: TcxDBTextEdit
      Left = 144
      Top = 52
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 250
    end
    object edtPONumber: TcxDBTextEdit
      Left = 144
      Top = 81
      DataBinding.DataField = 'PONumber'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 100
    end
    object edtVendor: TcxDBTextEdit
      Left = 144
      Top = 110
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 250
    end
    object edtReadyBy: TcxDBTextEdit
      Left = 597
      Top = 81
      DataBinding.DataField = 'ReadyBy'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 121
    end
    object edtCreatedDate: TcxDBDateEdit
      Left = 597
      Top = 23
      DataBinding.DataField = 'CreatedDate'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yyyy'
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 121
    end
    object edtReadyDate: TcxDBDateEdit
      Left = 597
      Top = 52
      DataBinding.DataField = 'ReadyDate'
      DataBinding.DataSource = dsPOHeader
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yyyy'
      Properties.ShowTime = False
      Properties.OnChange = edtReadyDatePropertiesChange
      TabOrder = 13
      Width = 121
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 185
    Width = 856
    Height = 409
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'PO Items'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 858
    object grdItems: TcxGrid
      Left = 1
      Top = 24
      Width = 848
      Height = 378
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 850
      object tvItems: TcxGridDBTableView
        OnEditing = tvItemsEditing
        DataController.DataSource = dsPOItems
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvItemsPartNumber
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvItemsCost
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvItemsTotal
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvItemsQty
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvItemsPartNumber
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvItemsCost
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvItemsTotal
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvItemsQty
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
        object tvItemsID: TcxGridDBColumn
          Caption = 'Item ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsPOHeaderID: TcxGridDBColumn
          Caption = 'PO Header ID'
          DataBinding.FieldName = 'POHeaderID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsPartNumber: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'PartNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvItemsProductName: TcxGridDBColumn
          Caption = 'Product Name'
          DataBinding.FieldName = 'ProductName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvItemsMaterial: TcxGridDBColumn
          Caption = 'Finish'
          DataBinding.FieldName = 'Material'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvItemsType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvItemsCenterToCenter: TcxGridDBColumn
          Caption = 'Center To Center'
          DataBinding.FieldName = 'CenterToCenter'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvItemsCost: TcxGridDBColumn
          DataBinding.FieldName = 'Cost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvItemsQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.styCustomerApproved
          Width = 65
        end
        object tvItemsTotal: TcxGridDBColumn
          DataBinding.FieldName = 'Total'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvItemsQtyEnteredBy: TcxGridDBColumn
          DataBinding.FieldName = 'QtyEnteredBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvItemsQtyEnteredDate: TcxGridDBColumn
          DataBinding.FieldName = 'QtyEnteredDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvItems: TcxGridLevel
        GridView = tvItems
      end
    end
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 160
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datPOHeader: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT H.ID'#13#10#9',H.PONumber'#13#10#9',H.CreatedDate'#13#10#9',H.ReadyDate'#13#10#9',H.R' +
      'eadyBy'#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARC' +
      'HAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS ' +
      'JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',V.CompanyName AS Vendor'#13#10'FROM POHea' +
      'ders H'#13#10#9'INNER JOIN vPOStage S ON S.POHeaderID = H.ID'#13#10#9'INNER JO' +
      'IN PCJobData JD ON JD.ID = H.JobID'#13#10#9'LEFT OUTER JOIN Vendor V ON' +
      ' V.VendorID = H.VendorID'#13#10'WHERE H.ID = :HeaderID'
    Parameters = <
      item
        Name = 'HeaderID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 280
    Top = 129
  end
  object dsPOHeader: TDataSource
    DataSet = datPOHeader
    Left = 328
    Top = 129
  end
  object datPOItems: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datPOItemsAfterOpen
    AfterPost = datPOItemsAfterPost
    OnCalcFields = datPOItemsCalcFields
    CommandText = 
      'SELECT POI.ID'#13#10#9',POI.POHeaderID'#13#10#9',POI.PartNumber'#13#10#9',POI.Qty'#13#10#9',' +
      'POI.Cost'#13#10#9',POI.ExtCost'#13#10#9',POI.QtyEnteredBy'#13#10#9',POI.QtyEnteredDat' +
      'e'#13#10#9',P.ProductName'#13#10#9',HF.Description AS Material'#13#10#9',HT.Descripti' +
      'on AS [Type]'#13#10#9',PC.CenterToCenter'#13#10'FROM POItems POI'#13#10#9'INNER JOIN' +
      ' POHeaders POH ON POH.ID = POI.POHeaderID'#13#10#9'LEFT OUTER JOIN Hard' +
      'ware.dbo.SKUs SKU ON SKU.PartNumber = POI.PartNumber AND SKU.Ven' +
      'dorID = POH.VendorID'#13#10#9'LEFT OUTER JOIN Hardware.dbo.Products P O' +
      'N P.ID = SKU.ProductID AND P.VendorID = POH.VendorID'#13#10#9'LEFT OUTE' +
      'R JOIN Hardware.dbo.ProductFinishes F ON F.ProductID = P.ID AND ' +
      'F.HardwareFinishID = SKU.ProductFinishID'#13#10#9'LEFT OUTER JOIN Hardw' +
      'are.dbo.HardwareFinishes HF ON HF.ID = F.HardwareFinishID'#13#10#9'LEFT' +
      ' OUTER JOIN Hardware.dbo.ProductChoices PC ON PC.ID = SKU.Produc' +
      'tChoiceID'#13#10#9'LEFT OUTER JOIN Hardware.dbo.HardwareTypes HT ON HT.' +
      'ID = PC.HardwareTypeID'#13#10'WHERE POI.POHeaderID = :HeaderID'
    Parameters = <
      item
        Name = 'HeaderID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 304
    Top = 409
    object datPOItemsID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datPOItemsPOHeaderID: TIntegerField
      FieldName = 'POHeaderID'
    end
    object datPOItemsPartNumber: TStringField
      FieldName = 'PartNumber'
      Size = 100
    end
    object datPOItemsQty: TBCDField
      FieldName = 'Qty'
      Precision = 18
    end
    object datPOItemsCost: TBCDField
      FieldName = 'Cost'
      Precision = 18
      Size = 2
    end
    object datPOItemsExtCost: TFMTBCDField
      FieldName = 'ExtCost'
      ReadOnly = True
      Precision = 37
      Size = 6
    end
    object datPOItemsQtyEnteredBy: TStringField
      FieldName = 'QtyEnteredBy'
      Size = 50
    end
    object datPOItemsQtyEnteredDate: TDateTimeField
      FieldName = 'QtyEnteredDate'
    end
    object datPOItemsProductName: TStringField
      FieldName = 'ProductName'
      Size = 300
    end
    object datPOItemsMaterial: TStringField
      FieldName = 'Material'
      Size = 300
    end
    object datPOItemsType: TStringField
      FieldName = 'Type'
      Size = 150
    end
    object datPOItemsCenterToCenter: TFloatField
      FieldName = 'CenterToCenter'
    end
    object datPOItemsTotal: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'Total'
      Calculated = True
    end
  end
  object dsPOItems: TDataSource
    DataSet = datPOItems
    Left = 352
    Top = 409
  end
end
