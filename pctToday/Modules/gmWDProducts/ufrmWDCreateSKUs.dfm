object frmWDCreateSKUs: TfrmWDCreateSKUs
  Left = 0
  Top = 0
  Caption = 'Wood Create SKUs'
  ClientHeight = 801
  ClientWidth = 1081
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
  object JvCaptionPanel4: TJvCaptionPanel
    Left = 0
    Top = 337
    Width = 1081
    Height = 464
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdSKU: TcxGrid
      Left = 1
      Top = 24
      Width = 1073
      Height = 433
      Align = alClient
      TabOrder = 0
      object tvSKU: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvSKUEditing
        DataController.DataSource = dsSKU
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWDProducts.styOddRow
        object tvSKUID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUProductID: TcxGridDBColumn
          DataBinding.FieldName = 'ProductID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUVendorID: TcxGridDBColumn
          DataBinding.FieldName = 'VendorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUSizing: TcxGridDBColumn
          DataBinding.FieldName = 'Sizing'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvSKUMinLength: TcxGridDBColumn
          Caption = 'Min. Length'
          DataBinding.FieldName = 'MinLength'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSKUMaxLength: TcxGridDBColumn
          Caption = 'Max. Length'
          DataBinding.FieldName = 'MaxLength'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSKUWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSKUThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 70
        end
        object tvSKUWasteFactor: TcxGridDBColumn
          Caption = 'Waste Factor'
          DataBinding.FieldName = 'WasteFactor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvSKUComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 358
        end
        object tvSKUDiscontinued: TcxGridDBColumn
          Caption = 'Discontinued Date'
          DataBinding.FieldName = 'Discontinued'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 96
        end
      end
      object lvSKU: TcxGridLevel
        GridView = tvSKU
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1081
    Height = 41
    Align = alTop
    TabOrder = 1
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
      Images = dmWDProducts.ButtonImageList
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
  object pnlTop: TPanel
    Left = 0
    Top = 41
    Width = 1081
    Height = 296
    Align = alTop
    TabOrder = 2
    object pnlProductInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 528
      Height = 294
      Align = alLeft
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
        Top = 143
        Width = 60
        Height = 15
        Alignment = taRightJustify
        Caption = 'Description'
      end
      object Label7: TLabel
        Left = 42
        Top = 233
        Width = 48
        Height = 15
        Alignment = taRightJustify
        Caption = 'Brochure'
      end
      object Label8: TLabel
        Left = 47
        Top = 262
        Width = 43
        Height = 15
        Alignment = taRightJustify
        Caption = 'WebSite'
      end
      object Label10: TLabel
        Left = 310
        Top = 27
        Width = 68
        Height = 15
        Alignment = taRightJustify
        Caption = 'MFG Process'
      end
      object Label3: TLabel
        Left = 36
        Top = 85
        Width = 54
        Height = 15
        Alignment = taRightJustify
        Caption = 'Collection'
        FocusControl = edtCollection
      end
      object Label4: TLabel
        Left = 51
        Top = 114
        Width = 39
        Height = 15
        Alignment = taRightJustify
        Caption = 'Species'
        FocusControl = edtSpecies
      end
      object edtProductName: TcxDBTextEdit
        Left = 96
        Top = 53
        DataBinding.DataField = 'ProductName'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 200
      end
      object mDescription: TcxDBMemo
        Left = 96
        Top = 140
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsProduct
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Height = 84
        Width = 411
      end
      object edtBrochure: TcxDBHyperLinkEdit
        Left = 96
        Top = 230
        DataBinding.DataField = 'Brochure'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 411
      end
      object edtWebSite: TcxDBHyperLinkEdit
        Left = 96
        Top = 259
        DataBinding.DataField = 'WebSite'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 411
      end
      object edtVendor: TcxDBTextEdit
        Left = 96
        Top = 24
        DataBinding.DataField = 'Vendor'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 200
      end
      object edtMfgProcess: TcxDBTextEdit
        Left = 384
        Top = 24
        DataBinding.DataField = 'MfgProcess'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 123
      end
      object edtCollection: TcxDBTextEdit
        Left = 96
        Top = 82
        DataBinding.DataField = 'Collection'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 200
      end
      object edtSpecies: TcxDBTextEdit
        Left = 96
        Top = 111
        DataBinding.DataField = 'Species'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 200
      end
    end
    object pnlSizes: TJvCaptionPanel
      Left = 529
      Top = 1
      Width = 551
      Height = 294
      Align = alClient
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
      TabOrder = 1
      object grdSizes: TcxGrid
        Left = 1
        Top = 24
        Width = 543
        Height = 238
        Align = alClient
        TabOrder = 0
        object tvSizes: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsSizes
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Sizes'
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmWDProducts.styOddRow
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
          object tvSizesSizing: TcxGridDBColumn
            DataBinding.FieldName = 'Sizing'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvSizesMinLength: TcxGridDBColumn
            Caption = 'Min. Length'
            DataBinding.FieldName = 'MinLength'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = '0.0000'
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesMaxLength: TcxGridDBColumn
            Caption = 'Max. Length'
            DataBinding.FieldName = 'MaxLength'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = '0.0000'
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesWidth: TcxGridDBColumn
            DataBinding.FieldName = 'Width'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = '0.0000'
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesThickness: TcxGridDBColumn
            DataBinding.FieldName = 'Thickness'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesThisOne: TcxGridDBColumn
            DataBinding.FieldName = 'ThisOne'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.NullStyle = nssUnchecked
            IsCaptionAssigned = True
          end
        end
        object lvSizes: TcxGridLevel
          GridView = tvSizes
        end
      end
      object btnCreateSKUs: TButton
        Left = 1
        Top = 262
        Width = 543
        Height = 25
        Action = acCreateSKUs
        Align = alBottom
        TabOrder = 1
      end
    end
  end
  object qryProduct: TFDQuery
    AfterPost = qryProductAfterPost
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      ''
      'SELECT P.ID'
      #9',P.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',P.PricingGroupID'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      #9',C.Description AS Collection'
      #9',S.Description AS Species'
      #9',S.MfgProcess'
      'FROM WDProducts P'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN WDCollections C ON C.ID = P.CollectionID'
      #9'LEFT OUTER JOIN WDSpecies S ON S.ID = P.SpeciesID'
      'WHERE P.ID = :ProductID')
    Left = 40
    Top = 184
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftString
        ParamType = ptInput
        Value = '5'
      end>
  end
  object dsProduct: TDataSource
    DataSet = qryProduct
    Left = 40
    Top = 232
  end
  object alDB: TActionList
    Images = dmWDProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 368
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
    object acCreateSKUs: TAction
      Category = 'DBAction'
      Caption = 'Create SKUs'
      Hint = 'Create SKUs'
      OnExecute = acCreateSKUsExecute
    end
  end
  object datSizes: TFDQuery
    OnNewRecord = datSizesNewRecord
    CachedUpdates = True
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM WDProductsizes'
      'WHERE ProductID = :ProductID')
    Left = 588
    Top = 130
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 213
      end>
    object datSizesID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datSizesProductID: TIntegerField
      FieldName = 'ProductID'
      Origin = 'ProductID'
    end
    object datSizesThickness: TStringField
      FieldName = 'Thickness'
      Origin = 'Thickness'
    end
    object datSizesThisOne: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'ThisOne'
    end
    object datSizesSizing: TStringField
      FieldName = 'Sizing'
    end
    object datSizesMinLength: TCurrencyField
      FieldName = 'MinLength'
      Origin = 'MinLength'
    end
    object datSizesMaxLength: TCurrencyField
      FieldName = 'MaxLength'
      Origin = 'MaxLength'
    end
    object datSizesWidth: TCurrencyField
      FieldName = 'Width'
      Origin = 'Width'
    end
  end
  object dsSizes: TDataSource
    DataSet = datSizes
    Left = 636
    Top = 130
  end
  object dsSKU: TDataSource
    DataSet = datSKUs
    Left = 242
    Top = 481
  end
  object datSKUs: TFDQuery
    BeforePost = datSKUsBeforePost
    OnNewRecord = datSKUsNewRecord
    CachedUpdates = True
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM WDSKUs S'
      'WHERE ProductID = :ProductID')
    Left = 240
    Top = 423
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 168
      end>
  end
  object qryWasteFactor: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT 1 AS WasteFactor'
      'FROM WDProducts P'
      'WHERE P.ID = :ProductID')
    Left = 392
    Top = 449
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
