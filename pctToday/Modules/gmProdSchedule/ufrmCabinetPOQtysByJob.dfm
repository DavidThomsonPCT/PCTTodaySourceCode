object frmCabinetPOQtysByJob: TfrmCabinetPOQtysByJob
  Left = 0
  Top = 0
  Caption = 'Cabinet PO Qtys'
  ClientHeight = 594
  ClientWidth = 1068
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
    Width = 1068
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 856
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
    Width = 1068
    Height = 88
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
    object cxLabel1: TcxLabel
      Left = 46
      Top = 29
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 78
    end
    object cxLabel2: TcxLabel
      Left = 21
      Top = 54
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 78
    end
    object cxLabel5: TcxLabel
      Left = 820
      Top = 24
      Caption = 'PO Created Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 911
    end
    object cxLabel6: TcxLabel
      Left = 424
      Top = 25
      Caption = 'Order Requested Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 543
    end
    object cxLabel7: TcxLabel
      Left = 435
      Top = 54
      Caption = 'Order Requested By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 543
    end
    object edtJobNumPart: TcxDBTextEdit
      Left = 84
      Top = 24
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 100
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 53
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 250
    end
    object edtReadyBy: TcxDBTextEdit
      Left = 549
      Top = 53
      DataBinding.DataField = 'ReadyBy'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object edtCreatedDate: TcxDBDateEdit
      Left = 917
      Top = 23
      DataBinding.DataField = 'CreatedDate'
      DataBinding.DataSource = dsPOHeader
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yyyy'
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 121
    end
    object edtReadyDate: TcxDBDateEdit
      Left = 549
      Top = 24
      DataBinding.DataField = 'ReadyDate'
      DataBinding.DataSource = dsPOHeader
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yyyy'
      Properties.ShowTime = False
      Properties.OnChange = edtReadyDatePropertiesChange
      TabOrder = 9
      Width = 121
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 1068
    Height = 465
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
    ExplicitTop = 161
    ExplicitWidth = 856
    ExplicitHeight = 433
    object grdItems: TcxGrid
      Left = 1
      Top = 24
      Width = 1060
      Height = 434
      Align = alClient
      TabOrder = 0
      ExplicitLeft = -2
      ExplicitTop = 16
      ExplicitWidth = 848
      ExplicitHeight = 402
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
        object tvItemsPONumber: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'PONumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvItemsVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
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
      'SELECT H.ID'#13#10#9',H.JobID'#13#10#9',H.PONumber'#13#10#9',H.CreatedDate'#13#10#9',H.Ready' +
      'Date'#13#10#9',H.ReadyBy'#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.Job' +
      'Num AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.P' +
      'art END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',V.CompanyName AS Vendor'#13 +
      #10'FROM POHeaders H'#13#10#9'INNER JOIN vPOStage S ON S.POHeaderID = H.ID' +
      #13#10#9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'#13#10#9'LEFT OUTER JOIN ' +
      'Vendor V ON V.VendorID = H.VendorID'#13#10'WHERE H.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 376
    Top = 121
  end
  object dsPOHeader: TDataSource
    DataSet = datPOHeader
    Left = 424
    Top = 121
  end
  object datPOItems: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datPOItemsAfterOpen
    AfterPost = datPOItemsAfterPost
    OnCalcFields = datPOItemsCalcFields
    CommandText = 
      'SELECT POI.ID'#13#10#9',POH.JobID'#13#10#9',POH.PONumber'#13#10#9',POI.POHeaderID'#13#10#9',' +
      'POI.PartNumber'#13#10#9',POI.Qty'#13#10#9',POI.Cost'#13#10#9',POI.ExtCost'#13#10#9',POI.QtyE' +
      'nteredBy'#13#10#9',POI.QtyEnteredDate'#13#10#9',P.ProductName'#13#10#9',HF.Descriptio' +
      'n AS Material'#13#10#9',HT.Description AS [Type]'#13#10#9',PC.CenterToCenter'#13#10 +
      #9',V.CompanyName AS Vendor'#13#10'FROM POItems POI'#13#10#9'INNER JOIN POHeade' +
      'rs POH ON POH.ID = POI.POHeaderID'#13#10#9'LEFT OUTER JOIN Hardware.dbo' +
      '.SKUs SKU ON SKU.PartNumber = POI.PartNumber AND SKU.VendorID = ' +
      'POH.VendorID'#13#10#9'LEFT OUTER JOIN Hardware.dbo.Products P ON P.ID =' +
      ' SKU.ProductID AND P.VendorID = POH.VendorID'#13#10#9'LEFT OUTER JOIN H' +
      'ardware.dbo.ProductFinishes F ON F.ProductID = P.ID AND F.Hardwa' +
      'reFinishID = SKU.ProductFinishID'#13#10#9'LEFT OUTER JOIN Hardware.dbo.' +
      'HardwareFinishes HF ON HF.ID = F.HardwareFinishID'#13#10#9'LEFT OUTER J' +
      'OIN Hardware.dbo.ProductChoices PC ON PC.ID = SKU.ProductChoiceI' +
      'D'#13#10#9'LEFT OUTER JOIN Hardware.dbo.HardwareTypes HT ON HT.ID = PC.' +
      'HardwareTypeID'#13#10#9'LEFT OUTER JOIN Vendor V ON V.VendorID = POH.Ve' +
      'ndorID'#13#10'WHERE POH.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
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
    object datPOItemsJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datPOItemsPONumber: TStringField
      FieldName = 'PONumber'
      ReadOnly = True
      Size = 23
    end
    object datPOItemsVendor: TStringField
      FieldName = 'Vendor'
      Size = 100
    end
  end
  object dsPOItems: TDataSource
    DataSet = datPOItems
    Left = 352
    Top = 409
  end
end
