object frmProductManufacturers: TfrmProductManufacturers
  Left = 0
  Top = 0
  Caption = 'Product Manufacturers'
  ClientHeight = 470
  ClientWidth = 460
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 460
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 72
    ExplicitTop = 32
    ExplicitWidth = 185
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 458
      Height = 39
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitWidth = 484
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
    end
  end
  object pnlProduct: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 460
    Height = 68
    Align = alTop
    Buttons = []
    Caption = 'Product'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 47
    ExplicitWidth = 440
    object Label1: TLabel
      Left = 11
      Top = 32
      Width = 23
      Height = 13
      Caption = 'SKU:'
      FocusControl = edtPCTSKU
    end
    object Label2: TLabel
      Left = 160
      Top = 32
      Width = 71
      Height = 13
      Caption = 'Product Name:'
      FocusControl = edtPCTProductDesc
    end
    object edtPCTSKU: TcxDBTextEdit
      Left = 40
      Top = 29
      DataBinding.DataField = 'PCTSku'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edtPCTProductDesc: TcxDBTextEdit
      Left = 237
      Top = 29
      DataBinding.DataField = 'PCTProductName'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 188
    end
  end
  object pnlManufacturers: TJvCaptionPanel
    Left = 0
    Top = 109
    Width = 460
    Height = 361
    Align = alClient
    Buttons = []
    Caption = 'Manufacturers'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 2
    ExplicitLeft = 8
    ExplicitTop = 152
    ExplicitWidth = 440
    ExplicitHeight = 201
    object grdManufacturer: TcxGrid
      Left = 1
      Top = 25
      Width = 452
      Height = 329
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 16
      ExplicitTop = 32
      ExplicitWidth = 449
      ExplicitHeight = 305
      object tvManufacturer: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProductManufacturer
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Product Manufacturer'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        object tvManufacturerProductID: TcxGridDBColumn
          Caption = 'Product ID'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvManufacturerManufacturerID: TcxGridDBColumn
          Caption = 'Manufacturer'
          DataBinding.FieldName = 'ManufacturerID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ManufacturerID'
          Properties.ListColumns = <
            item
              FieldName = 'ManufacturerName'
            end>
          Properties.ListSource = dsManufacturers
          HeaderAlignmentHorz = taCenter
          Width = 332
        end
        object tvManufacturerOrderOfPreference: TcxGridDBColumn
          Caption = 'Order Of Preference'
          DataBinding.FieldName = 'OrderOfPreference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvManufacturer: TcxGridLevel
        GridView = tvManufacturer
      end
    end
  end
  object datProductManufacturer: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT PS.ManufacturerID, PS.ProductID, PS.OrderOfPreference'#13#10'FROM P' +
      'roductManufacturers PS'#13#10'WHERE PS.ProductID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 64
    Top = 152
  end
  object dsProductManufacturer: TDataSource
    DataSet = cdsProductManufacturer
    Left = 64
    Top = 320
  end
  object qryManufacturers: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT S.* '#13#10'FROM ProductManufacturer S'#13#10'--'#9'LEFT OUTER JOIN ProductS' +
      'uppliers PS ON S.ManufacturerID = PS.ManufacturerID'#13#10'--'#9'LEFT OUTER JOIN ' +
      'Product P ON P.ProductID = PS.ProductID'#13#10'--WHERE P.ProductID IS ' +
      'NULL'#13#10'ORDER BY ManufacturerName'
    Parameters = <>
    Left = 208
    Top = 173
  end
  object dsManufacturers: TDataSource
    DataSet = qryManufacturers
    Left = 208
    Top = 221
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    Top = 264
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save changes'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object cdsProductManufacturer: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspProductManufacturer'
    OnNewRecord = cdsProductManufacturerNewRecord
    Left = 64
    Top = 261
  end
  object dspProductManufacturer: TDataSetProvider
    DataSet = datProductManufacturer
    Left = 64
    Top = 205
  end
  object qryProduct: TADODataSet
    Connection = dmProducts.conProducts
    LockType = ltReadOnly
    CommandText = 
      'SELECT ProductID, PCTSKU, PCTProductName'#13#10'FROM Product '#13#10'WHERE P' +
      'roductID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 208
    Top = 301
  end
  object dsProduct: TDataSource
    DataSet = qryProduct
    Left = 208
    Top = 349
  end
end
