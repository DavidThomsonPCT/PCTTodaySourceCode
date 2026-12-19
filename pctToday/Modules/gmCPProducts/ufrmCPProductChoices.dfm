object frmCPProductChoices: TfrmCPProductChoices
  Left = 0
  Top = 0
  Caption = 'Product Choices'
  ClientHeight = 560
  ClientWidth = 630
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 630
    Height = 120
    Align = alTop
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
    object Label2: TLabel
      Left = 3
      Top = 56
      Width = 77
      Height = 15
      Alignment = taRightJustify
      Caption = 'Product Name'
      FocusControl = edtProductName
    end
    object Label1: TLabel
      Left = 43
      Top = 27
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Vendor'
      FocusControl = edtVendor
    end
    object Label3: TLabel
      Left = 10
      Top = 85
      Width = 70
      Height = 15
      Alignment = taRightJustify
      Caption = 'Material Type'
      FocusControl = edtMaterialType
    end
    object Label4: TLabel
      Left = 351
      Top = 27
      Width = 54
      Height = 15
      Alignment = taRightJustify
      Caption = 'Collection'
      FocusControl = edtCollection
    end
    object Label5: TLabel
      Left = 309
      Top = 56
      Width = 96
      Height = 15
      Alignment = taRightJustify
      Caption = 'Construction Type'
      FocusControl = edtConstructionType
    end
    object edtProductName: TcxDBTextEdit
      Left = 86
      Top = 53
      DataBinding.DataField = 'ProductName'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtVendor: TcxDBTextEdit
      Left = 86
      Top = 24
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtMaterialType: TcxDBTextEdit
      Left = 86
      Top = 82
      DataBinding.DataField = 'MaterialType'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtCollection: TcxDBTextEdit
      Left = 411
      Top = 24
      DataBinding.DataField = 'Collection'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 175
    end
    object edtConstructionType: TcxDBTextEdit
      Left = 411
      Top = 53
      DataBinding.DataField = 'ConstructionType'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 175
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 161
    Width = 273
    Height = 399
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
    TabOrder = 1
    object grdProductFinishes: TcxGrid
      Left = 1
      Top = 24
      Width = 265
      Height = 368
      Align = alClient
      TabOrder = 0
      object tvProductFinishes: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProductColors
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ColorID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCPProducts.styOddRow
        object tvProductFinishesColorID: TcxGridDBColumn
          DataBinding.FieldName = 'ColorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProductFinishesColor: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 204
        end
        object tvProductFinishesHasFinish: TcxGridDBColumn
          DataBinding.FieldName = 'HasColor'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 55
          IsCaptionAssigned = True
        end
      end
      object lvProductFinishes: TcxGridLevel
        GridView = tvProductFinishes
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 273
    Top = 161
    Width = 357
    Height = 399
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
      Width = 349
      Height = 368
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
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSizesLength
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Sizes'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCPProducts.styOddRow
        object tvSizesID: TcxGridDBColumn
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
        object tvSizesProductID: TcxGridDBColumn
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
        object tvSizesLength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSizesWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSizesShapeID: TcxGridDBColumn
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
          Width = 85
        end
      end
      object lvSizes: TcxGridLevel
        GridView = tvSizes
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 630
    Height = 41
    Align = alTop
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCPProducts.ButtonImageList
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
    end
  end
  object alDB: TActionList
    Images = dmCPProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 256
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
  end
  object qryProduct: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.MaterialTypeID'
      #9',MT.Description AS MaterialType'
      #9',P.VendorID'
      #9',V.CompanyName  AS Vendor'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.CollectionID'
      #9',PT.Description AS Collection'
      #9',P.ConstructionTypeID'
      #9',BM.Description AS ConstructionType'
      #9',PG.Description AS PricingGroup'
      'FROM CPProducts P'
      #9'LEFT OUTER JOIN CPMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN CPCollections PT ON PT.ID = P.CollectionID'
      
        #9'LEFT OUTER JOIN CPConstructionTypes BM ON BM.ID = P.Constructio' +
        'nTypeID'
      #9'LEFT OUTER JOIN CPPricingGroup PG ON PG.ID = P.PricingGroupID'
      'WHERE P.ID = :ProductID')
    Left = 216
    Top = 96
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 168
      end>
  end
  object datProductColors: TFDQuery
    CachedUpdates = True
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT F.ID AS ColorID'
      #9',F.Description AS Color'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasColor'
      'FROM CPColors F'
      
        #9'LEFT OUTER JOIN (SELECT * FROM CPProductColors WHERE ProductID ' +
        '= :ProductID) PF ON PF.ColorID = F.ID'
      'ORDER BY F.Description')
    Left = 64
    Top = 231
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9
      end>
    object datProductColorsColorID: TFDAutoIncField
      FieldName = 'ColorID'
      Origin = 'ColorID'
    end
    object datProductColorsColor: TStringField
      FieldName = 'Color'
      Origin = 'Color'
      Size = 150
    end
    object datProductColorsHasColor: TBooleanField
      FieldName = 'HasColor'
      Origin = 'HasColor'
    end
  end
  object datSizes: TFDQuery
    BeforePost = datSizesBeforePost
    OnNewRecord = datSizesNewRecord
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CPProductSizes'
      'WHERE ProductID = :ProductID')
    Left = 447
    Top = 279
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProduct: TDataSource
    DataSet = qryProduct
    Left = 264
    Top = 96
  end
  object dsProductColors: TDataSource
    DataSet = datProductColors
    Left = 96
    Top = 231
  end
  object dsSizes: TDataSource
    DataSet = datSizes
    Left = 503
    Top = 279
  end
  object cmdSaveProductColors: TFDCommand
    Connection = dmCPProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @COLORID INT = :ColorID'
      'DECLARE @CHECKED BIT = :Checked'
      ''
      'IF @CHECKED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      
        '        INSERT INTO CPProductColors VALUES (@PRODUCTID, @COLORID' +
        ')'
      #9'END TRY'
      #9'BEGIN CATCH'
      '       -- No Error Needed'
      #9'END CATCH'#9
      'END'
      'ELSE'
      'IF @CHECKED = 0'
      'BEGIN'
      
        #9'DELETE FROM CPProductColors WHERE ProductID = @PRODUCTID AND Co' +
        'lorID =  @COLORID'
      'END')
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COLORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHECKED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 97
    Top = 321
  end
  object qrySizeExists: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS AlreadyExists'
      'FROM CPProductSizes'
      'WHERE ProductID = :ProductID AND '
      #9'Length = :Length AND '
      #9'Width = :Width AND '
      #9'ShapeID = :ShapeID')
    Left = 353
    Top = 321
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LENGTH'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WIDTH'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SHAPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryShapes: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CPShapes')
    Left = 497
    Top = 377
  end
  object dsShapes: TDataSource
    DataSet = qryShapes
    Left = 529
    Top = 377
  end
  object MainMenu1: TMainMenu
    Left = 137
    Top = 1
    object Modules1: TMenuItem
      Caption = 'Modules'
      object ColorTypes1: TMenuItem
        Caption = 'Color Types'
        OnClick = ColorTypes1Click
      end
      object Color1: TMenuItem
        Caption = 'Color'
        OnClick = Color1Click
      end
    end
  end
end
