object frmProductLocations: TfrmProductLocations
  Left = 0
  Top = 0
  Caption = 'Product Locations'
  ClientHeight = 461
  ClientWidth = 489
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
    Width = 489
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 487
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
    Width = 489
    Height = 87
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
      Left = 32
      Top = 32
      Width = 59
      Height = 13
      Caption = 'Product SKU'
      FocusControl = edtProductID
    end
    object Label2: TLabel
      Left = 24
      Top = 59
      Width = 67
      Height = 13
      Caption = 'Product Name'
      FocusControl = edtProductDesc
    end
    object edtProductID: TcxDBTextEdit
      Left = 97
      Top = 29
      DataBinding.DataField = 'ProductID'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtProductDesc: TcxDBTextEdit
      Left = 97
      Top = 56
      DataBinding.DataField = 'ProductName'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 345
    end
  end
  object pnlSuppliers: TJvCaptionPanel
    Left = 0
    Top = 128
    Width = 489
    Height = 333
    Align = alClient
    Buttons = []
    Caption = 'Location'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 2
    object grdVendor: TcxGrid
      Left = 1
      Top = 26
      Width = 481
      Height = 300
      Align = alClient
      TabOrder = 0
      object tvVendor: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProductLocations
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Product Vendor'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        object tvVendorProductID: TcxGridDBColumn
          Caption = 'Product SKU'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvVendorProductLocationID: TcxGridDBColumn
          Caption = 'Product Location'
          DataBinding.FieldName = 'ProductLocationID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ProductLocationID'
          Properties.ListColumns = <
            item
              FieldName = 'ProductLocationName'
            end>
          Properties.ListSource = dsLocation
          HeaderAlignmentHorz = taCenter
          Width = 433
        end
      end
      object lvVendor: TcxGridLevel
        GridView = tvVendor
      end
    end
  end
  object datProductLocations: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT  PL.*'#13#10'FROM ProductLocations PL'#13#10'WHERE PL.ProductID = :Pr' +
      'oductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 99
      end>
    Left = 64
    Top = 160
  end
  object dsProductLocations: TDataSource
    DataSet = cdsProductLocations
    Left = 64
    Top = 320
  end
  object qryLocation: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT L.* '#13#10'FROM ProductLocation L'#13#10'ORDER BY ProductLocationNam' +
      'e'
    Parameters = <>
    Left = 208
    Top = 173
  end
  object dsLocation: TDataSource
    DataSet = qryLocation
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
  object cdsProductLocations: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspProductLocations'
    OnNewRecord = cdsProductLocationsNewRecord
    Left = 64
    Top = 269
  end
  object dspProductLocations: TDataSetProvider
    DataSet = datProductLocations
    Left = 64
    Top = 205
  end
  object qryProduct: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT P.ProductID, PN.ProductName'#13#10'FROM Product P'#13#10#9'LEFT OUTER ' +
      'JOIN ProductName PN ON PN.ProductNameID = P.ProductNameID'#13#10'WHERE' +
      ' P.ProductID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 99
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
