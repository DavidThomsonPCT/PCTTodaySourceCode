object frmHardwareProductDEF: TfrmHardwareProductDEF
  Left = 0
  Top = 0
  Caption = 'Hardware Product'
  ClientHeight = 786
  ClientWidth = 1093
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
    Width = 1093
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
      Images = dmHardwareProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Tag = 1
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Tag = 1
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Tag = 1
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Tag = 1
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Tag = 1
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object btnCreateSKUs: TButton
      Tag = 1
      Left = 960
      Top = 8
      Width = 97
      Height = 25
      Action = acCreateSKUs
      TabOrder = 2
    end
    object btnProductChoices: TButton
      Tag = 1
      Left = 785
      Top = 8
      Width = 144
      Height = 25
      Caption = 'Create Product Choices'
      TabOrder = 1
      OnClick = btnProductChoicesClick
    end
    object btnDiscontinueProduct: TButton
      Tag = 1
      Left = 408
      Top = 8
      Width = 121
      Height = 25
      Caption = 'Discontinue Product'
      TabOrder = 3
      OnClick = btnDiscontinueProductClick
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 41
    Width = 1093
    Height = 326
    Align = alTop
    TabOrder = 1
    object pnlProductInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 528
      Height = 324
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Product Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label1: TLabel
        Left = 53
        Top = 27
        Width = 37
        Height = 15
        Alignment = taRightJustify
        Caption = 'Vendor'
      end
      object Label2: TLabel
        Left = 13
        Top = 56
        Width = 77
        Height = 15
        Alignment = taRightJustify
        Caption = 'Product Name'
        FocusControl = edtProductName
      end
      object Label6: TLabel
        Left = 30
        Top = 85
        Width = 60
        Height = 15
        Alignment = taRightJustify
        Caption = 'Description'
      end
      object Label8: TLabel
        Left = 47
        Top = 218
        Width = 43
        Height = 15
        Alignment = taRightJustify
        Caption = 'WebSite'
      end
      object edtProductName: TcxDBTextEdit
        Tag = 1
        Left = 96
        Top = 53
        DataBinding.DataField = 'ProductName'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 200
      end
      object cbVendorID: TcxDBLookupComboBox
        Tag = 1
        Left = 96
        Top = 24
        DataBinding.DataField = 'VendorID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'VendorID'
        Properties.ListColumns = <
          item
            FieldName = 'Vendor'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsVendors
        Properties.OnChange = cbVendorIDPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 200
      end
      object mDescription: TcxDBMemo
        Tag = 1
        Left = 96
        Top = 82
        DataBinding.DataField = 'ProductDescription'
        DataBinding.DataSource = dsProduct
        Properties.ScrollBars = ssVertical
        TabOrder = 2
        Height = 127
        Width = 411
      end
      object edtWebSite: TcxDBHyperLinkEdit
        Tag = 1
        Left = 96
        Top = 215
        DataBinding.DataField = 'WebSite'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.UsePrefix = upNever
        TabOrder = 3
        Width = 411
      end
    end
    object pnlFinishes: TJvCaptionPanel
      Left = 529
      Top = 1
      Width = 256
      Height = 324
      Align = alRight
      AutoDrag = False
      Buttons = []
      Caption = 'Finishes'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdFinishes: TcxGrid
        Left = 1
        Top = 24
        Width = 248
        Height = 293
        Align = alClient
        TabOrder = 0
        object tvFinishes: TcxGridDBTableView
          OnEditing = tvFinishesEditing
          DataController.DataSource = dsProductFinishes
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvFinishesHardwareFinish
            end>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmHardwareProducts.styOddRow
          object tvFinishesProductID: TcxGridDBColumn
            DataBinding.FieldName = 'ProductID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvFinishesFinishID: TcxGridDBColumn
            DataBinding.FieldName = 'FinishID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvFinishesHardwareFinish: TcxGridDBColumn
            Caption = 'Finish'
            DataBinding.FieldName = 'HardwareFinish'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 203
          end
        end
        object lvFinishes: TcxGridLevel
          GridView = tvFinishes
        end
      end
    end
    object pnlSizes: TJvCaptionPanel
      Left = 785
      Top = 1
      Width = 307
      Height = 324
      Align = alRight
      AutoDrag = False
      Buttons = []
      Caption = 'Sizes'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdSizes: TcxGrid
        Left = 1
        Top = 24
        Width = 299
        Height = 293
        Align = alClient
        TabOrder = 0
        object tvSizes: TcxGridDBTableView
          OnEditing = tvFinishesEditing
          DataController.DataSource = dsProductChoices
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvSizesCenterToCenter
            end>
          NewItemRow.InfoText = 'Click here to add a new Sizes'
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmHardwareProducts.styOddRow
          object tvSizesID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvSizesProductID: TcxGridDBColumn
            DataBinding.FieldName = 'ProductID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvSizesCenterToCenter: TcxGridDBColumn
            Caption = 'Center To Center'
            DataBinding.FieldName = 'CenterToCenter'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesOverall: TcxGridDBColumn
            DataBinding.FieldName = 'Overall'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesHardwareType: TcxGridDBColumn
            Caption = 'Type'
            DataBinding.FieldName = 'HardwareType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
        end
        object lvSizes: TcxGridLevel
          GridView = tvSizes
        end
      end
    end
  end
  object pnlProductSKUs: TJvCaptionPanel
    Left = 0
    Top = 367
    Width = 1093
    Height = 419
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Product SKU'#39's'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdSKUs: TcxGrid
      Left = 1
      Top = 24
      Width = 1085
      Height = 388
      Align = alClient
      TabOrder = 0
      object tvSKUs: TcxGridDBTableView
        OnDblClick = tvSKUsDblClick
        OnEditing = tvFinishesEditing
        DataController.DataSource = dsSKU
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = ',0'
            Kind = skSum
          end>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmHardwareProducts.styOddRow
        object tvSKUsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUsProductID: TcxGridDBColumn
          Caption = 'Product ID'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUsVendorID: TcxGridDBColumn
          Caption = 'Vendor ID'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUsProductFinishID: TcxGridDBColumn
          Caption = 'Product Finish ID'
          DataBinding.FieldName = 'ProductFinishID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUsProductChoiceID: TcxGridDBColumn
          Caption = 'Product Choice ID'
          DataBinding.FieldName = 'ProductChoiceID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUsHardwareType: TcxGridDBColumn
          Caption = 'Type'
          DataBinding.FieldName = 'HardwareType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSKUsDiscontinuedReasonID: TcxGridDBColumn
          Caption = 'Discontinued Reason ID'
          DataBinding.FieldName = 'DiscontinuedReasonID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUsFinish: TcxGridDBColumn
          DataBinding.FieldName = 'Finish'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSKUsCenterToCenter: TcxGridDBColumn
          DataBinding.FieldName = 'CenterToCenter'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSKUsOverAll: TcxGridDBColumn
          DataBinding.FieldName = 'OverAll'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSKUsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvSKUsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvSKUsPartNumber: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'PartNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSKUsDiscontinuedDate: TcxGridDBColumn
          Caption = 'Discontinued Date'
          DataBinding.FieldName = 'DiscontinuedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object tvSKUsDiscontinuedBy: TcxGridDBColumn
          Caption = 'Discontinued By'
          DataBinding.FieldName = 'DiscontinuedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvSKUs: TcxGridLevel
        GridView = tvSKUs
      end
    end
  end
  object datProduct: TFDQuery
    BeforePost = datProductBeforePost
    AfterPost = datProductAfterPost
    Connection = dmHardwareProducts.conHardware
    SQL.Strings = (
      'SELECT *'
      'FROM Products'
      'WHERE ID = :ProductID')
    Left = 136
    Top = 224
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftString
        ParamType = ptInput
        Value = '5'
      end>
  end
  object qryVendors: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT V.VendorID'
      #9',V.CompanyName AS Vendor'
      'FROM mpcs.dbo.VendorProductLines VPL'
      #9'INNER JOIN mpcs.dbo.Vendor V ON V.VendorID = VPL.VendorID'
      'WHERE VPL.ProductLineID = 1'
      'ORDER BY V.CompanyName'
      '')
    Left = 368
    Top = 73
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 400
    Top = 73
  end
  object dsProduct: TDataSource
    DataSet = datProduct
    Left = 168
    Top = 224
  end
  object alDB: TActionList
    Images = dmHardwareProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 440
    Top = 72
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
    object acCreateSKUs: TAction
      Category = 'DBAction'
      Caption = 'Create SKUs'
      Hint = 'Create SKUs'
      OnExecute = acCreateSKUsExecute
    end
    object acVendor: TAction
      Category = 'DBAction'
      Caption = 'Vendor'
    end
  end
  object qryProductChoices: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PC.*'
      #9',HT.Description AS Hardwaretype'
      'FROM ProductChoices PC'
      #9'LEFT OUTER JOIN Hardwaretypes HT ON HT.ID = PC.HardwareTypeID'
      'WHERE ProductID = :ProductID')
    Left = 844
    Top = 114
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 213
      end>
  end
  object dsProductChoices: TDataSource
    DataSet = qryProductChoices
    Left = 844
    Top = 170
  end
  object qrySKUs: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'SELECT S.*'
      #9',HF.Description AS Finish'
      #9',PC.CenterToCenter'
      #9',PC.OverAll'
      #9',PC.HardwareTypeID'
      #9',HT.Description AS HardwareType'
      #9',P.ProductName'
      #9',V.CompanyName AS Vendor'
      'FROM SKUs S'
      #9'LEFT OUTER JOIN Products P ON P.ID = S.ProductID'
      #9'LEFT OUTER JOIN mpcs.dbo.Vendor V ON V.VendorID = S.VendorID'
      
        #9'LEFT OUTER JOIN ProductFinishes PF ON PF.ProductID = S.ProductI' +
        'D AND PF.HardwareFinishID = S.ProductFinishID'
      
        #9'LEFT OUTER JOIN HardwareFinishes HF ON HF.ID = PF.HardwareFinis' +
        'hID'
      #9'LEFT OUTER JOIN ProductChoices PC ON PC.ID = S.ProductChoiceID'
      #9'LEFT OUTER JOIN HardwareTypes HT ON HT.ID = PC.HardwareTypeID'
      'WHERE S.ProductID = @PRODUCTID')
    Left = 344
    Top = 543
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSKU: TDataSource
    DataSet = qrySKUs
    Left = 338
    Top = 609
  end
  object qryProductExists: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS Found'
      'FROM Products'
      'WHERE VendorID = :VendorID'
      #9'AND ProductName = :ProductName'
      '')
    Left = 272
    Top = 169
    ParamData = <
      item
        Name = 'VENDORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProductFinishes: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT F.ProductID'
      #9',F.HardwareFinishID'
      #9',HF.Description AS HardwareFinish'
      'FROM ProductFinishes F'
      
        #9'LEFT OUTER JOIN HardwareFinishes HF ON HF.ID = F.HardwareFinish' +
        'ID'
      'WHERE F.ProductID = :ProductID')
    Left = 601
    Top = 122
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsProductFinishes: TDataSource
    DataSet = qryProductFinishes
    Left = 633
    Top = 122
  end
end
