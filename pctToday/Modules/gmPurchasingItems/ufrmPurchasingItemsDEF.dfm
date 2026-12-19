object frmPurchasingItemsDEF: TfrmPurchasingItemsDEF
  Left = 2104
  Top = 53
  Caption = 'Part DEF'
  ClientHeight = 640
  ClientWidth = 773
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 773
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
  object pnlPurchasingItems: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 773
    Height = 253
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Manufacturer Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 22
      Top = 24
      Caption = 'Manufacturer'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 91
    end
    object cxLabel2: TcxLabel
      Left = 56
      Top = 52
      Caption = 'Part #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 91
    end
    object cxLabel3: TcxLabel
      Left = 37
      Top = 78
      Caption = 'Part Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 91
    end
    object cxLabel4: TcxLabel
      Left = 34
      Top = 105
      Caption = 'Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 91
    end
    object cxLabel5: TcxLabel
      Left = 442
      Top = 24
      Caption = 'Image'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 476
    end
    object cbManufacturerID: TcxDBLookupComboBox
      Left = 97
      Top = 23
      DataBinding.DataField = 'ManufacturerID'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsManufacturers
      TabOrder = 5
      Width = 200
    end
    object edtPartNumber: TcxDBTextEdit
      Left = 97
      Top = 50
      DataBinding.DataField = 'PartNumber'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 200
    end
    object edtPartName: TcxDBTextEdit
      Left = 97
      Top = 77
      DataBinding.DataField = 'PartName'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 200
    end
    object mPartDescription: TcxDBMemo
      Left = 97
      Top = 104
      DataBinding.DataField = 'PartDescription'
      DataBinding.DataSource = dsItem
      TabOrder = 8
      Height = 137
      Width = 328
    end
    object imgPartImage: TcxDBImage
      Left = 482
      Top = 24
      DataBinding.DataField = 'PartImage'
      DataBinding.DataSource = dsItem
      TabOrder = 9
      Height = 217
      Width = 275
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 403
    Width = 773
    Height = 237
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Vendors'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdVendors: TcxGrid
      Left = 1
      Top = 24
      Width = 765
      Height = 206
      Align = alClient
      TabOrder = 0
      object tvVendors: TcxGridDBTableView
        OnEditing = tvVendorsEditing
        DataController.DataSource = dsVendors
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'VendorID;CVID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvVendorsVendorID
          end>
        NewItemRow.InfoText = 'Click here to add a new Vendor'
        NewItemRow.Visible = True
        OptionsBehavior.AlwaysShowEditor = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebForFocusedRecord
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPurchasingItems.styOddRow
        Styles.Header = dmPurchasingItems.styBold
        OnCustomDrawColumnHeader = tvVendorsCustomDrawColumnHeader
        object tvVendorsCVID: TcxGridDBColumn
          DataBinding.FieldName = 'CVID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 55
        end
        object tvVendorsVendorID: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'VendorID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsVendorsList
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 260
        end
        object tvVendorsItemSKU: TcxGridDBColumn
          Caption = 'SKU'
          DataBinding.FieldName = 'ItemSKU'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 188
        end
        object tvVendorsItemPartNumber: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'ItemPartNumber'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvVendorsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvVendorsPrice: TcxGridDBColumn
          DataBinding.FieldName = 'Price'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 110
        end
        object tvVendorsVendorStockItem: TcxGridDBColumn
          Caption = 'Vendor Stock Item'
          DataBinding.FieldName = 'VendorStockItem'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvVendorsUpdatePrice: TcxGridDBColumn
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Update Price'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvVendorsUpdatePricePropertiesButtonClick
          Width = 105
        end
      end
      object lvVendors: TcxGridLevel
        GridView = tvVendors
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 294
    Width = 773
    Height = 109
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'PCT Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object cxLabel6: TcxLabel
      Left = 17
      Top = 25
      Caption = 'Main Category'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 91
    end
    object cxLabel7: TcxLabel
      Left = 21
      Top = 50
      Caption = 'Sub Category'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 91
    end
    object cxLabel8: TcxLabel
      Left = 14
      Top = 77
      Caption = 'PCT Stock Item'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 91
    end
    object cbMainCategoryID: TcxDBLookupComboBox
      Left = 97
      Top = 23
      DataBinding.DataField = 'MainCategoryID'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMainCategories
      TabOrder = 3
      Width = 200
    end
    object cbSubCategoryID: TcxDBLookupComboBox
      Left = 97
      Top = 50
      DataBinding.DataField = 'SubCategoryID'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'SubCategoryID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSubCategories
      TabOrder = 4
      Width = 200
    end
    object cbPCTStockItem: TcxDBImageComboBox
      Left = 97
      Top = 77
      DataBinding.DataField = 'PCTStockItem'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 5
      Width = 121
    end
  end
  object alDB: TActionList
    Images = dmPurchasingItems.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 544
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
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsItem: TDataSource
    DataSet = datItem
    Left = 448
    Top = 152
  end
  object datItem: TFDQuery
    Connection = dmPurchasingItems.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM MTOItems'
      'WHERE CVID = :CVID')
    Left = 416
    Top = 153
    ParamData = <
      item
        Name = 'CVID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryManufacturers: TFDQuery
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MTOItemsManufacturers'
      'ORDER BY Description ')
    Left = 336
    Top = 65
  end
  object dsManufacturers: TDataSource
    DataSet = qryManufacturers
    Left = 368
    Top = 65
  end
  object qryMainCategories: TFDQuery
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MTOItemMainCategories'
      'ORDER BY Description')
    Left = 368
    Top = 321
  end
  object dsMainCategories: TDataSource
    DataSet = qryMainCategories
    Left = 400
    Top = 321
  end
  object qrySubCategories: TFDQuery
    MasterSource = dsMainCategories
    MasterFields = 'ID'
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MTOItemSubCategories'
      'WHERE MainCategoryID = :ID')
    Left = 368
    Top = 353
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSubCategories: TDataSource
    DataSet = qrySubCategories
    Left = 400
    Top = 353
  end
  object datVendors: TFDQuery
    OnNewRecord = datVendorsNewRecord
    Connection = dmPurchasingItems.conMPCS
    SQL.Strings = (
      'SELECT'
      '    IV.CVID'
      '    ,IV.VendorID'
      '    ,IV.ItemSKU'
      '    ,IV.ItemPartNumber'
      '    ,IV.Description'
      '    ,IV.VendorStockItem'
      '    ,P.Price'
      'FROM MTOVendorItems IV'
      
        '    LEFT OUTER JOIN MTOVendorItemPrices P ON P.CVID = IV.CVID AN' +
        'D P.VendorID = IV.VendorID'
      'WHERE IV.CVID = :CVID ')
    Left = 512
    Top = 507
    ParamData = <
      item
        Name = 'CVID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsVendors: TDataSource
    DataSet = datVendors
    Left = 544
    Top = 507
  end
  object qryVendorsList: TFDQuery
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT V.VendorID'
      #9',V.CompanyName'
      'FROM Vendor V'
      'CROSS APPLY'
      '('
      '    SELECT TOP (1) sh.Status'
      '    FROM VendorStatusHistory sh'
      '    WHERE sh.VendorID = V.VendorID'
      '    ORDER BY sh.Status DESC'
      ') s'
      'WHERE s.Status = '#39'Open'#39
      'ORDER BY V.CompanyName;')
    Left = 352
    Top = 513
  end
  object dsVendorsList: TDataSource
    DataSet = qryVendorsList
    Left = 384
    Top = 513
  end
end
