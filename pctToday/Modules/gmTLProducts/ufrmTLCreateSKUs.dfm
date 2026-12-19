object frmTLCreateSKUs: TfrmTLCreateSKUs
  Left = 0
  Top = 0
  Caption = 'Tile Create SKUs'
  ClientHeight = 801
  ClientWidth = 1551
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
    Width = 1551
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
      Width = 1543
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
        Styles.ContentOdd = dmTLProducts.styOddRow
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
        object tvSKUColorID: TcxGridDBColumn
          Caption = 'Color'
          DataBinding.FieldName = 'ColorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsColors
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvSKUFinishID: TcxGridDBColumn
          Caption = 'Finish'
          DataBinding.FieldName = 'FinishID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFinishes
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvSKUWallOnlyID: TcxGridDBColumn
          Caption = 'WallOnly ID'
          DataBinding.FieldName = 'WallOnlyID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUWallOnly: TcxGridDBColumn
          Caption = 'Wall Only '
          DataBinding.FieldName = 'WallOnlyID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWallOnlyes
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSKULength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = ',0.0000'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = ',0.0000'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUMosaic: TcxGridDBColumn
          DataBinding.FieldName = 'Mosaic'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Yes'
            'No')
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvSKUShapeID: TcxGridDBColumn
          Caption = 'Shape'
          DataBinding.FieldName = 'ShapeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsShapes
          HeaderAlignmentHorz = taCenter
          Width = 70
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
        object tvSKUShapeDescription: TcxGridDBColumn
          Caption = 'Shape Description'
          DataBinding.FieldName = 'ShapeDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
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
    Width = 1551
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
      Images = dmTLProducts.ButtonImageList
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
    Width = 1551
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
      object Label3: TLabel
        Left = 20
        Top = 85
        Width = 70
        Height = 15
        Alignment = taRightJustify
        Caption = 'Material Type'
      end
      object Label5: TLabel
        Left = 327
        Top = 27
        Width = 51
        Height = 15
        Alignment = taRightJustify
        Caption = 'Wall Only'
      end
      object Label6: TLabel
        Left = 30
        Top = 114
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
        Top = 111
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsProduct
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Height = 113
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
      object edtMatertialType: TcxDBTextEdit
        Left = 96
        Top = 82
        DataBinding.DataField = 'MatertialType'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 200
      end
      object edtWallOnly: TcxDBTextEdit
        Left = 384
        Top = 24
        DataBinding.DataField = 'WallOnly'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 123
      end
    end
    object pnlFinishes: TJvCaptionPanel
      Left = 793
      Top = 1
      Width = 264
      Height = 294
      Align = alLeft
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
      object cgFinishes: TcxCheckGroup
        Left = 6
        Top = 24
        Caption = 'Product Finishes'
        Properties.Items = <>
        Properties.ReadOnly = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Height = 94
        Width = 245
      end
    end
    object pnlSizes: TJvCaptionPanel
      Left = 1057
      Top = 1
      Width = 493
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
      TabOrder = 2
      object grdSizes: TcxGrid
        Left = 1
        Top = 24
        Width = 485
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
          Styles.ContentOdd = dmTLProducts.styOddRow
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
          object tvSizesLength: TcxGridDBColumn
            DataBinding.FieldName = 'Length'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = ',0.0000;(,000.00)'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvSizesWidth: TcxGridDBColumn
            DataBinding.FieldName = 'Width'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = ',0.0000;(,000.00)'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvSizesThickness: TcxGridDBColumn
            DataBinding.FieldName = 'Thickness'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 75
          end
          object tvSizesMosaic: TcxGridDBColumn
            DataBinding.FieldName = 'Mosaic'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvSizesShapeID: TcxGridDBColumn
            Caption = 'Shape'
            DataBinding.FieldName = 'ShapeID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListSource = dsShapes
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvSizesShapeDescription: TcxGridDBColumn
            Caption = 'Shape Description'
            DataBinding.FieldName = 'ShapeDescription'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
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
        Width = 485
        Height = 25
        Action = acCreateSKUs
        Align = alBottom
        TabOrder = 1
      end
    end
    object pnlColors: TJvCaptionPanel
      Left = 529
      Top = 1
      Width = 264
      Height = 294
      Align = alLeft
      Buttons = []
      Caption = 'Colors'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      object ScrollBox1: TScrollBox
        Left = 0
        Top = 19
        Width = 257
        Height = 267
        TabOrder = 0
        object cgColors: TcxCheckGroup
          Left = 3
          Top = 3
          Caption = 'Product Colors'
          Properties.Items = <>
          Properties.ReadOnly = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Height = 94
          Width = 230
        end
      end
    end
  end
  object qryProduct: TFDQuery
    AfterPost = qryProductAfterPost
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      ''
      'SELECT P.ID'
      #9',P.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',P.MaterialTypeID'
      #9',MT.Description AS MatertialType'
      #9',P.PricingGroupID'
      #9',P.WallOnlyID'
      #9',BM.Description AS WallOnly'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      'FROM TLProducts P'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN TLMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN TLWallOnly BM ON BM.ID = P.WallOnlyID'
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
  object qryProductFinishes: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT F.ID AS FinishID'
      #9',F.Description AS Finish'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasFinish'
      'FROM TLFinishes F'
      
        #9'INNER JOIN (SELECT * FROM TLProductFinishes WHERE ProductID = :' +
        'ProductID) PF ON PF.FinishID = F.ID'
      'ORDER BY F.Description')
    Left = 823
    Top = 174
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object alDB: TActionList
    Images = dmTLProducts.ButtonImageList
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
    BeforePost = datSizesBeforePost
    OnNewRecord = datSizesNewRecord
    CachedUpdates = True
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TLProductsizes'
      'WHERE ProductID = :ProductID')
    Left = 1196
    Top = 146
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 213
      end>
    object datSizesThisOne: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'ThisOne'
    end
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
    object datSizesShapeID: TIntegerField
      FieldName = 'ShapeID'
      Origin = 'ShapeID'
    end
    object datSizesMosaic: TStringField
      FieldName = 'Mosaic'
      Origin = 'Mosaic'
      Size = 3
    end
    object datSizesShapeDescription: TStringField
      FieldName = 'ShapeDescription'
      Origin = 'ShapeDescription'
      Size = 150
    end
    object datSizesLength: TCurrencyField
      FieldName = 'Length'
      Origin = 'Length'
    end
    object datSizesWidth: TCurrencyField
      FieldName = 'Width'
      Origin = 'Width'
    end
  end
  object dsSizes: TDataSource
    DataSet = datSizes
    Left = 1196
    Top = 210
  end
  object dsSKU: TDataSource
    DataSet = datSKUs
    Left = 242
    Top = 481
  end
  object datSKUs: TFDQuery
    BeforePost = datSKUsBeforePost
    CachedUpdates = True
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'S.ID'
      #9',S.ProductID'
      #9',S.VendorID'
      #9',S.ShapeID'
      #9',S.ShapeDescription'
      #9',S.ColorID'
      #9',S.FinishID'
      #9',S.WallOnlyID'
      #9',BM.Description AS WallOnly'
      #9',S.Comments'
      #9',S.Thickness'
      #9',S.Length'
      #9',S.Width'
      #9',S.WasteFactor'
      #9',S.Discontinued'
      #9',S.Mosaic'
      #9',S.LoggedBy'
      #9',S.LoggedDate'
      'FROM TLSKUs S'
      #9'LEFT OUTER JOIN TLWallOnly BM ON BM.ID = S.WallOnlyID'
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
  object qryFinishes: TFDQuery
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TLFinishes'
      'ORDER BY Description')
    Left = 544
    Top = 449
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 544
    Top = 505
  end
  object qryWallOnlyes: TFDQuery
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TLWallOnly')
    Left = 720
    Top = 457
  end
  object dsWallOnlyes: TDataSource
    DataSet = qryWallOnlyes
    Left = 720
    Top = 513
  end
  object qryWasteFactor: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT 1 AS WasteFactor'
      'FROM TLProducts P'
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
  object qryProductColors: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT F.ID AS ColorID'
      #9',F.Description AS Color'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasColor'
      'FROM TLColors F'
      
        #9'INNER JOIN (SELECT * FROM TLProductColors WHERE ProductID = :Pr' +
        'oductID) PF ON PF.ColorID = F.ID'
      'ORDER BY F.Description')
    Left = 623
    Top = 174
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryColors: TFDQuery
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TLColors'
      'ORDER BY Description')
    Left = 352
    Top = 545
  end
  object dsColors: TDataSource
    DataSet = qryColors
    Left = 352
    Top = 601
  end
  object qryShapes: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TLShapes'
      'ORDER BY Description')
    Left = 1123
    Top = 145
  end
  object dsShapes: TDataSource
    DataSet = qryShapes
    Left = 1123
    Top = 201
  end
  object qryShapeAbnormal: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT CAST(CASE WHEN Description = '#39'Abnormal'#39' THEN 1 ELSE 0 END' +
        ' AS BIT)  AS ShapeAbnormal'
      'FROM TLShapes'
      'WHERE ID = :ShapeID')
    Left = 824
    Top = 489
    ParamData = <
      item
        Name = 'SHAPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
  end
end
