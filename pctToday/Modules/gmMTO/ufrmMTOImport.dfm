object frmMTOImport: TfrmMTOImport
  Left = 0
  Top = 0
  Caption = 'Import'
  ClientHeight = 423
  ClientWidth = 1076
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 66
    Width = 1076
    Height = 357
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Cut & Paste to Import'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 569
      Top = 26
      Height = 283
      ExplicitLeft = 536
      ExplicitTop = 256
      ExplicitHeight = 100
    end
    object grdImport: TcxGrid
      Left = 572
      Top = 26
      Width = 497
      Height = 283
      Align = alClient
      TabOrder = 0
      object tvImport: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsImport
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Column = tvImportiQty
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvImportPartNumber
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        object tvImportRecId: TcxGridDBColumn
          DataBinding.FieldName = 'RecId'
          Visible = False
        end
        object tvImportQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvImportiQty: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'iQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvImportPartNumber: TcxGridDBColumn
          Caption = 'Part Number'
          DataBinding.FieldName = 'PartNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvImportWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportHeight: TcxGridDBColumn
          DataBinding.FieldName = 'Height'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportCab: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Cab'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 114
        end
        object tvImportFeet: TcxGridDBColumn
          Caption = 'Sq. Ft.'
          DataBinding.FieldName = 'Feet'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 101
        end
      end
      object lvImport: TcxGridLevel
        GridView = tvImport
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 309
      Width = 1068
      Height = 41
      Align = alBottom
      TabOrder = 1
      DesignSize = (
        1068
        41)
      object btnCreateItems: TButton
        Left = 945
        Top = 9
        Width = 105
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'Create MTO Items'
        Enabled = False
        TabOrder = 0
        OnClick = btnCreateItemsClick
      end
    end
    object pnlMemo: TPanel
      Left = 1
      Top = 26
      Width = 568
      Height = 283
      Align = alLeft
      TabOrder = 2
      object Memo1: TMemo
        Left = 1
        Top = 1
        Width = 424
        Height = 281
        Align = alLeft
        Lines.Strings = (
          'Qty'#9'Width'#9'Height'#9'Cab #'#9'Sq. Ft.'#9'Rec'#39'd'#9'Unit Cost'#9'Amount'#9
          '2'#9'12  3/4 '#9'9  5/8 '#9'6-20'#9'3.00'#9'_________'#9#9#9
          '2'#9'12  1/2 '#9'9  5/8 '#9'6-18'#9'3.00'#9'_________'#9#9#9
          '2'#9'12  1/2 '#9'9  5/8 '#9'6-42'#9'3.00'#9'_________'#9#9#9
          '2'#9'11  3/16'#9'9  5/8 '#9'6-29'#9'3.00'#9'_________'#9#9#9
          '2'#9'11  3/16'#9'9  5/8 '#9'6-35'#9'3.00'#9'_________'#9#9#9
          '1'#9'11  1/8 '#9'9  5/8 '#9'6-39'#9'3.00'#9'_________'#9#9#9
          '1'#9'11  1/16'#9'9  5/8 '#9'6-27'#9'3.00'#9'_________'#9#9#9
          '1'#9'11  1/16'#9'9  5/8 '#9'6-37'#9'3.00'#9'_________'#9#9#9
          '1'#9'11  1/16'#9'9  5/8 '#9'6-38'#9'3.00'#9'_________'#9#9#9
          '1'#9'11  1/16'#9'9  5/8 '#9'6-40'#9'3.00'#9'_________'#9#9#9
          '2'#9'10  3/8 '#9'9  5/8 '#9'6-21'#9'3.00'#9'_________'#9#9#9
          '2'#9'10  5/16'#9'9  5/8 '#9'6-23'#9'3.00'#9'_________'#9#9#9)
        TabOrder = 0
        OnChange = Memo1Change
      end
      object btnImport: TButton
        Left = 439
        Top = 16
        Width = 105
        Height = 33
        Caption = 'Import >>>'
        Enabled = False
        TabOrder = 1
        OnClick = btnImportClick
      end
    end
  end
  object pnlItemDescription: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1076
    Height = 66
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Item Description'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 1
    object lbItemDescription: TLabel
      Left = 24
      Top = 32
      Width = 82
      Height = 13
      Caption = 'Item Description:'
    end
    object edtItemDescription: TEdit
      Left = 112
      Top = 29
      Width = 257
      Height = 21
      TabOrder = 0
    end
  end
  object mImport: TdxMemData
    Indexes = <>
    SortOptions = []
    OnCalcFields = mImportCalcFields
    Left = 696
    Top = 104
    object mImportQty: TStringField
      DisplayWidth = 20
      FieldName = 'Qty'
    end
    object mImportWidth: TStringField
      FieldName = 'Width'
    end
    object mImportHeight: TStringField
      FieldName = 'Height'
    end
    object mImportCab: TStringField
      FieldName = 'Cab'
    end
    object mImportFeet: TStringField
      FieldName = 'Feet'
    end
    object mImportPartNumber: TStringField
      FieldKind = fkCalculated
      FieldName = 'PartNumber'
      Size = 50
      Calculated = True
    end
    object mImportiQty: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'iQty'
      Calculated = True
    end
  end
  object dsImport: TDataSource
    DataSet = mImport
    Left = 752
    Top = 104
  end
  object datMTOOrders: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT * FROM MTO_Orders WHERE MTO_ID = :MTOID')
    Left = 489
    Top = 180
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
