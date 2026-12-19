object frmPurchasingVendorItemsPriceDEF: TfrmPurchasingVendorItemsPriceDEF
  Left = 0
  Top = 0
  Caption = 'SKU Price History'
  ClientHeight = 392
  ClientWidth = 305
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
    Width = 305
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPurchasingItems.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 305
    Height = 86
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Vendor / SKU'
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
      Left = 11
      Top = 24
      Caption = 'Vendor'
      TabOrder = 0
    end
    object cxLabel2: TcxLabel
      Left = 17
      Top = 53
      Caption = 'SKU #'
      TabOrder = 1
    end
    object edtVendor: TcxDBTextEdit
      Left = 58
      Top = 23
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsVendorSKU
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtItemSKU: TcxDBTextEdit
      Left = 58
      Top = 52
      DataBinding.DataField = 'ItemSKU'
      DataBinding.DataSource = dsVendorSKU
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 127
    Width = 305
    Height = 265
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Pricing Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdPrices: TcxGrid
      Left = 1
      Top = 24
      Width = 297
      Height = 234
      Align = alClient
      TabOrder = 0
      object tvPrices: TcxGridDBTableView
        OnEditing = tvPricesEditing
        DataController.DataSource = dsPriceHistory
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPricesPrice
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a SKU Price'
        NewItemRow.Visible = True
        OptionsBehavior.AlwaysShowEditor = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPurchasingItems.styOddRow
        Styles.Header = dmPurchasingItems.styBold
        OnCustomDrawColumnHeader = tvPricesCustomDrawColumnHeader
        object tvPricesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricesVendorID: TcxGridDBColumn
          DataBinding.FieldName = 'VendorID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricesCVID: TcxGridDBColumn
          DataBinding.FieldName = 'CVID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricesPrice: TcxGridDBColumn
          DataBinding.FieldName = 'Price'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 148
        end
        object tvPricesExpirationDate: TcxGridDBColumn
          Caption = 'Expiration Date'
          DataBinding.FieldName = 'ExpirationDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yyyy'
          HeaderAlignmentHorz = taCenter
          Width = 114
        end
        object tvPricesLoggedBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricesLoggedDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvPrices: TcxGridLevel
        GridView = tvPrices
      end
    end
  end
  object datPriceHistory: TFDQuery
    OnNewRecord = datPriceHistoryNewRecord
    Connection = dmPurchasingItems.conMPCS
    SQL.Strings = (
      'SELECT ID'
      '    ,VendorID'
      '    ,CVID'
      '    ,Price'
      '    ,ExpirationDate'
      '    ,LoggedBy'
      '    ,LoggedDate'
      'FROM MTOVendorItemPrices'
      'WHERE VendorID  = :VendorID'
      '    AND CVID = :CVID'
      '')
    Left = 80
    Top = 248
    ParamData = <
      item
        Name = 'VENDORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CVID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPriceHistory: TDataSource
    DataSet = datPriceHistory
    Left = 112
    Top = 248
  end
  object alDB: TActionList
    Images = dmPurchasingItems.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 144
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Hint = 'New Price'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object qryVendorSKU: TFDQuery
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT I.CVID'
      '    ,I.VendorID'
      '    ,I.ItemSKU'
      '    ,V.CompanyName AS Vendor'
      'FROM MTOVendorItems I'
      '    INNER JOIN Vendor V ON V.VendorID = I.VendorID'
      'WHERE I.CVID = :CVID'
      '    AND I.VendorID = :VendorID')
    Left = 184
    Top = 73
    ParamData = <
      item
        Name = 'CVID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VENDORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsVendorSKU: TDataSource
    DataSet = qryVendorSKU
    Left = 224
    Top = 73
  end
end
