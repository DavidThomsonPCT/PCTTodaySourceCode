object frmProductTypes: TfrmProductTypes
  Left = 0
  Top = 0
  Caption = 'Product Types'
  ClientHeight = 470
  ClientWidth = 447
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
    Width = 447
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 445
      Height = 39
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProducts.ButtonImageList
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
    end
  end
  object pnlProduct: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 447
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
  object pnlTypes: TJvCaptionPanel
    Left = 0
    Top = 109
    Width = 447
    Height = 361
    Align = alClient
    Buttons = []
    Caption = 'Types'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 2
    object grdType: TcxGrid
      Left = 1
      Top = 25
      Width = 439
      Height = 329
      Align = alClient
      TabOrder = 0
      object tvType: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProductType
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Product Type'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        object tvTypeProductID: TcxGridDBColumn
          Caption = 'Product ID'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvTypeTypeID: TcxGridDBColumn
          Caption = 'Type'
          DataBinding.FieldName = 'ProductTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ProductTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'ProductTypeName'
            end>
          Properties.ListSource = dsProductTypes
          HeaderAlignmentHorz = taCenter
          Width = 400
        end
      end
      object lvType: TcxGridLevel
        GridView = tvType
      end
    end
  end
  object datProductType: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT PC.ProductTypeID, PC.ProductID'#13#10'FROM ProductTypes PC'#13#10'WHE' +
      'RE PC.ProductID = :ProductID'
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
  object dsProductType: TDataSource
    DataSet = cdsProductType
    Left = 64
    Top = 320
  end
  object qryProductTypes: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT S.* '#13#10'FROM ProductType S'#13#10'--'#9'LEFT OUTER JOIN ProductSuppl' +
      'iers PS ON S.TypeID = PS.TypeID'#13#10'--'#9'LEFT OUTER JOIN Product P ON' +
      ' P.ProductID = PS.ProductID'#13#10'--WHERE P.ProductID IS NULL'#13#10'ORDER ' +
      'BY ProductTypeName'
    Parameters = <>
    Left = 208
    Top = 173
  end
  object dsProductTypes: TDataSource
    DataSet = qryProductTypes
    Left = 208
    Top = 221
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    Top = 264
    object acSave: TAction
      Caption = '&Save'
      Hint = 'Save changes'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object cdsProductType: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspProductType'
    OnNewRecord = cdsProductTypeNewRecord
    Left = 64
    Top = 261
  end
  object dspProductType: TDataSetProvider
    DataSet = datProductType
    Left = 64
    Top = 205
  end
  object qryProduct: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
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
