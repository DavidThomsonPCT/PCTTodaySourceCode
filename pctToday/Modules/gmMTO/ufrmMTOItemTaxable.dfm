object frmMTOItemTaxable: TfrmMTOItemTaxable
  Left = 0
  Top = 0
  Caption = 'Taxable Items?'
  ClientHeight = 478
  ClientWidth = 742
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 742
    Height = 41
    Align = alTop
    TabOrder = 0
    object tbMeeting: TToolBar
      Left = 1
      Top = 1
      Width = 798
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Color = clBtnFace
      Images = dmMTO.imgList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object tbSeparator1: TToolButton
        Left = 0
        Top = 0
        Width = 10
        Caption = 'tbSeparator1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 10
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 51
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 92
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 742
    Height = 437
    Align = alClient
    TabOrder = 1
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 740
      Height = 435
      Align = alClient
      TabOrder = 0
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsMTOItems
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPartNum
          end
          item
            Format = '$,0.00'
            Kind = skSum
            Column = tvPOPrice
          end
          item
            Format = '$,0.00'
            Kind = skSum
            Column = tvSalesTax
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvQty
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMTO.styOddRow
        object tvID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMTO_ID: TcxGridDBColumn
          Caption = 'MTO#'
          DataBinding.FieldName = 'MTO_ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPartNum: TcxGridDBColumn
          Caption = 'Part#'
          DataBinding.FieldName = 'PartNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 121
        end
        object tvPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPreOrderedQty: TcxGridDBColumn
          Caption = 'Pre Ordered Qty'
          DataBinding.FieldName = 'PreOrderedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          HeaderAlignmentHorz = taCenter
        end
        object tvQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 48
        end
        object tvPOPrice: TcxGridDBColumn
          Caption = 'Price'
          DataBinding.FieldName = 'POPrice'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvTaxable: TcxGridDBColumn
          DataBinding.FieldName = 'Taxable'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvTaxRate: TcxGridDBColumn
          Caption = 'Tax Rate'
          DataBinding.FieldName = 'TaxRate'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = ',0.0000;(,0.0000)'
          HeaderAlignmentHorz = taCenter
        end
        object tvSalesTax: TcxGridDBColumn
          Caption = 'Sales Tax'
          DataBinding.FieldName = 'SalesTaxCalc'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 67
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object dsMTOItems: TDataSource
    DataSet = datMTOItems
    Left = 158
    Top = 112
  end
  object alTax: TActionList
    Images = dmMTO.imgList
    OnUpdate = alTaxUpdate
    Left = 56
    Top = 96
    object acSave: TAction
      Category = 'DBAction'
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datMTOItems: TFDQuery
    OnCalcFields = datMTOItemsCalcFields
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',MTO_ID'
      #9',PartNum'
      #9',PartDescription'
      #9',Qty'
      #9',POPrice'
      #9',SalesTaxCalc'
      #9',Taxable'
      #9',TaxRate'
      #9',ItemSourceID'
      #9',PreOrderedQty'
      'FROM MTO_Orders'
      'WHERE MTO_ID = :MTOID'
      #9'AND Parts_CancelledDate IS NULL')
    Left = 128
    Top = 113
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datMTOItemsID: TFMTBCDField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
      Precision = 18
      Size = 0
    end
    object datMTOItemsMTO_ID: TWideStringField
      FieldName = 'MTO_ID'
      Origin = 'MTO_ID'
      Size = 50
    end
    object datMTOItemsPartNum: TWideStringField
      FieldName = 'PartNum'
      Origin = 'PartNum'
      Size = 50
    end
    object datMTOItemsPartDescription: TWideStringField
      FieldName = 'PartDescription'
      Origin = 'PartDescription'
      Size = 500
    end
    object datMTOItemsQty: TFloatField
      FieldName = 'Qty'
      Origin = 'Qty'
    end
    object datMTOItemsPOPrice: TCurrencyField
      FieldName = 'POPrice'
      Origin = 'POPrice'
    end
    object datMTOItemsTaxable: TBooleanField
      FieldName = 'Taxable'
      Origin = 'Taxable'
    end
    object datMTOItemsItemSourceID: TStringField
      FieldName = 'ItemSourceID'
      Origin = 'ItemSourceID'
      Size = 1
    end
    object datMTOItemsPreOrderedQty: TFloatField
      FieldName = 'PreOrderedQty'
      Origin = 'PreOrderedQty'
    end
    object datMTOItemsTaxRate: TFloatField
      FieldName = 'TaxRate'
      Origin = 'TaxRate'
    end
    object datMTOItemsSalesTaxCalc: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'SalesTaxCalc'
    end
  end
end
