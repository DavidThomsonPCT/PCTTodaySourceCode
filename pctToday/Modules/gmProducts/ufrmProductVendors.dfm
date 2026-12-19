object frmProductVendors: TfrmProductVendors
  Left = 0
  Top = 0
  Caption = 'Product Vendors'
  ClientHeight = 493
  ClientWidth = 943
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
    Width = 943
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 877
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 941
      Height = 39
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitWidth = 875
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
        Visible = False
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
        Visible = False
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
        Visible = False
      end
      object btnProductVendor: TToolButton
        Left = 94
        Top = 0
        Caption = 'New Product Vendor'
        ImageIndex = 2
        OnClick = btnProductVendorClick
      end
    end
  end
  object pnlProduct: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 943
    Height = 60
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
    ExplicitWidth = 877
    object Label1: TLabel
      Left = 11
      Top = 32
      Width = 45
      Height = 13
      Caption = 'PDS SKU:'
      FocusControl = edtProductID
    end
    object Label2: TLabel
      Left = 291
      Top = 32
      Width = 71
      Height = 13
      Caption = 'Product Name:'
      FocusControl = edtProductDesc
    end
    object edtProductID: TcxDBTextEdit
      Left = 59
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
      Left = 368
      Top = 29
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
    Top = 101
    Width = 943
    Height = 392
    Align = alClient
    Buttons = []
    Caption = 'Vendors'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 877
    object grdVendor: TcxGrid
      Left = 1
      Top = 26
      Width = 935
      Height = 359
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 869
      object tvVendor: TcxGridDBTableView
        OnDblClick = tvVendorDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvVendorEditing
        DataController.DataSource = dsProductVendor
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
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        object tvVendorID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvVendorProductID: TcxGridDBColumn
          Caption = 'Product ID'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvVendorVendorID: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'VendorID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsVendors
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvVendorVendorSKU: TcxGridDBColumn
          Caption = 'Vendor SKU'
          DataBinding.FieldName = 'VendorSKU'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvVendorSQFTCost: TcxGridDBColumn
          Caption = 'SQFT Cost'
          DataBinding.FieldName = 'SQFTCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvVendorSlabCost: TcxGridDBColumn
          Caption = 'Slab Cost'
          DataBinding.FieldName = 'SlabCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvVendorCostEffectiveDate: TcxGridDBColumn
          Caption = 'Cost Effective Date'
          DataBinding.FieldName = 'CostEffectiveDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvVendorOrderOfPreference: TcxGridDBColumn
          Caption = 'Order Of Preference'
          DataBinding.FieldName = 'OrderOfPreference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvVendorVendorDiscontinuedDate: TcxGridDBColumn
          Caption = 'Vendor Discontinued Date'
          DataBinding.FieldName = 'VendorDiscontinuedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvVendorVendorGroupID: TcxGridDBColumn
          Caption = 'Vendor Group'
          DataBinding.FieldName = 'VendorGroupID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'VendorGroupID'
          Properties.ListColumns = <
            item
              FieldName = 'VendorGroupName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsVendorGroup
          HeaderAlignmentHorz = taCenter
          Width = 107
        end
      end
      object lvVendor: TcxGridLevel
        GridView = tvVendor
      end
    end
  end
  object datProductVendor: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT  PS.*'#13#10'FROM ProductVendors PS'#13#10'WHERE PS.ProductID = :Prod' +
      'uctID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 10
      end>
    Left = 64
    Top = 256
  end
  object dsProductVendor: TDataSource
    DataSet = cdsProductVendor
    Left = 64
    Top = 384
  end
  object qryVendors: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT V.* '#13#10'FROM mpcs.dbo.Vendor V'#13#10'ORDER BY CompanyName'
    Parameters = <>
    Left = 208
    Top = 237
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 208
    Top = 285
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
  object cdsProductVendor: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspProductVendor'
    OnNewRecord = cdsProductVendorNewRecord
    Left = 64
    Top = 341
  end
  object dspProductVendor: TDataSetProvider
    DataSet = datProductVendor
    Left = 64
    Top = 301
  end
  object qryProduct: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT P.ProductID, PN.ProductName'#13#10'FROM Product P'#13#10#9'INNER JOIN ' +
      'ProductName PN ON PN.ProductNameID = P.ProductNameID'#13#10'WHERE Prod' +
      'uctID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 10
      end>
    Left = 208
    Top = 341
  end
  object dsProduct: TDataSource
    DataSet = qryProduct
    Left = 208
    Top = 389
  end
  object qryVendorGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM VendorGroup'#13#10
    Parameters = <>
    Left = 512
    Top = 237
  end
  object dsVendorGroup: TDataSource
    DataSet = qryVendorGroup
    Left = 512
    Top = 293
  end
end
