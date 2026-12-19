object frmTLProductChoices: TfrmTLProductChoices
  Left = 0
  Top = 0
  Caption = 'Product Choices'
  ClientHeight = 560
  ClientWidth = 1059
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
    Width = 1059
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
    object Label5: TLabel
      Left = 314
      Top = 27
      Width = 51
      Height = 15
      Alignment = taRightJustify
      Caption = 'Wall Only'
      FocusControl = edtWallOnly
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
    object edtWallOnly: TcxDBTextEdit
      Left = 371
      Top = 24
      DataBinding.DataField = 'WallOnly'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 175
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 305
    Top = 161
    Width = 244
    Height = 399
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
    object grdProductFinishes: TcxGrid
      Left = 1
      Top = 24
      Width = 236
      Height = 368
      Align = alClient
      TabOrder = 0
      object tvProductFinishes: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProductFinishes
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'FinishID'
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
        Styles.ContentOdd = dmTLProducts.styOddRow
        object tvProductFinishesFinishID: TcxGridDBColumn
          DataBinding.FieldName = 'FinishID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProductFinishesFinish: TcxGridDBColumn
          DataBinding.FieldName = 'Finish'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvProductFinishesHasFinish: TcxGridDBColumn
          DataBinding.FieldName = 'HasFinish'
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
    Left = 549
    Top = 161
    Width = 510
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
      Width = 502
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
        Styles.ContentOdd = dmTLProducts.styOddRow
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
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = '0.0000'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSizesWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = '0.0000'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSizesThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 85
        end
        object tvSizesMosaic: TcxGridDBColumn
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
        object tvSizesShapeDescription: TcxGridDBColumn
          Caption = 'Shape Description'
          DataBinding.FieldName = 'ShapeDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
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
    Width = 1059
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
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel
    Left = 0
    Top = 161
    Width = 305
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
    TabOrder = 4
    object grdColors: TcxGrid
      Left = 1
      Top = 24
      Width = 297
      Height = 368
      Align = alClient
      TabOrder = 0
      object tvColors: TcxGridDBTableView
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
        Styles.ContentOdd = dmTLProducts.styOddRow
        object tvColorsColorID: TcxGridDBColumn
          DataBinding.FieldName = 'ColorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvColorsColor: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvColorsColorType: TcxGridDBColumn
          Caption = 'Color Type'
          DataBinding.FieldName = 'ColorType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvColorsHasColor: TcxGridDBColumn
          DataBinding.FieldName = 'HasColor'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 56
          IsCaptionAssigned = True
        end
      end
      object lvColors: TcxGridLevel
        GridView = tvColors
      end
    end
  end
  object alDB: TActionList
    Images = dmTLProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 160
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
    Connection = dmTLProducts.conMPCS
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
      #9',P.WallOnlyID'
      #9',BM.Description AS WallOnly'
      #9',PG.Description AS PricingGroup'
      'FROM TLProducts P'
      #9'LEFT OUTER JOIN TLMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN TLWallOnly BM ON BM.ID = P.WallOnlyID'
      #9'LEFT OUTER JOIN TLPricingGroup PG ON PG.ID = P.PricingGroupID'
      'WHERE P.ID = :ProductID')
    Left = 584
    Top = 64
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 168
      end>
  end
  object datProductFinishes: TFDQuery
    CachedUpdates = True
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT F.ID AS FinishID'
      #9',F.Description AS Finish'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasFinish'
      'FROM TLFinishes F'
      
        #9'LEFT OUTER JOIN (SELECT * FROM TLProductFinishes WHERE ProductI' +
        'D = :ProductID) PF ON PF.FinishID = F.ID'
      'ORDER BY F.Description')
    Left = 360
    Top = 231
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9
      end>
    object datProductFinishesFinishID: TFDAutoIncField
      FieldName = 'FinishID'
      Origin = 'FinishID'
    end
    object datProductFinishesFinish: TStringField
      FieldName = 'Finish'
      Origin = 'Finish'
      ReadOnly = True
      Size = 150
    end
    object datProductFinishesHasFinish: TBooleanField
      FieldName = 'HasFinish'
      Origin = 'HasFinish'
    end
  end
  object datSizes: TFDQuery
    BeforePost = datSizesBeforePost
    OnNewRecord = datSizesNewRecord
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TLProductsizes'
      'WHERE ProductID = :ProductID')
    Left = 615
    Top = 271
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
    Left = 656
    Top = 64
  end
  object dsProductFinishes: TDataSource
    DataSet = datProductFinishes
    Left = 472
    Top = 231
  end
  object dsSizes: TDataSource
    DataSet = datSizes
    Left = 615
    Top = 327
  end
  object cmdSaveProductFinishes: TFDCommand
    Connection = dmTLProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @FINISHID INT = :FinishID'
      'DECLARE @CHECKED BIT = :Checked'
      ''
      'IF @CHECKED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      
        '        INSERT INTO TLProductFinishes VALUES (@PRODUCTID, @FINIS' +
        'HID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      '       -- No Error Needed'
      #9'END CATCH'#9
      'END'
      'ELSE'
      'IF @CHECKED = 0'
      'BEGIN'
      
        #9'DELETE FROM TLProductFinishes WHERE ProductID = @PRODUCTID AND ' +
        'FinishID =  @FINISHID'
      'END')
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FINISHID'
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
    Left = 417
    Top = 297
  end
  object qrySizeExists: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS AlreadyExists'
      'FROM TLProductsizes'
      'WHERE ProductID = :ProductID AND '
      #9'Length = :Length AND '
      #9'Width = :Width AND '
      #9'ShapeID = :ShapeID')
    Left = 665
    Top = 393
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
  object datProductColors: TFDQuery
    CachedUpdates = True
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT F.ID AS ColorID'
      #9',F.Description AS Color'
      #9',T.Description AS ColorType'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasColor'
      'FROM TLColors F'
      
        #9'LEFT OUTER JOIN (SELECT * FROM TLProductColors WHERE ProductID ' +
        '= :ProductID) PF ON PF.ColorID = F.ID'
      #9'LEFT OUTER JOIN TLColorTypes T ON T.ID = F.ColorTypeID'
      'ORDER BY F.Description')
    Left = 80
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
    end
    object datProductColorsColor: TStringField
      FieldName = 'Color'
      ReadOnly = True
      Size = 150
    end
    object datProductColorsHasColor: TBooleanField
      FieldName = 'HasColor'
    end
    object datProductColorsColorType: TStringField
      FieldName = 'ColorType'
      Origin = 'ColorType'
      ProviderFlags = []
      Size = 150
    end
  end
  object dsProductColors: TDataSource
    DataSet = datProductColors
    Left = 80
    Top = 287
  end
  object cmdSaveProductColors: TFDCommand
    Connection = dmTLProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @COLORID INT = :ColorID'
      'DECLARE @CHECKED BIT = :Checked'
      ''
      'IF @CHECKED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      
        '        INSERT INTO TLProductColors VALUES (@PRODUCTID, @COLORID' +
        ')'
      #9'END TRY'
      #9'BEGIN CATCH'
      '       -- No Error Needed'
      #9'END CATCH'#9
      'END'
      'ELSE'
      'IF @CHECKED = 0'
      'BEGIN'
      
        #9'DELETE FROM TLProductColors WHERE ProductID = @PRODUCTID AND Co' +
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
        Name = 'ColorID'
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
    Left = 121
    Top = 393
  end
  object qryShapes: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TLShapes')
    Left = 715
    Top = 257
  end
  object dsShapes: TDataSource
    DataSet = qryShapes
    Left = 715
    Top = 313
  end
  object MainMenu1: TMainMenu
    Left = 394
    Top = 105
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Finishes1: TMenuItem
        Caption = 'Finishes'
        OnClick = Finishes1Click
      end
      object Finishes2: TMenuItem
        Caption = 'Shapes'
        OnClick = Finishes2Click
      end
      object Colors1: TMenuItem
        Caption = 'Colors'
        OnClick = Colors1Click
      end
    end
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
    Left = 872
    Top = 252
    ParamData = <
      item
        Name = 'SHAPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
  end
  object qryShapeDescriptionExists: TFDQuery
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'COUNT(ID) AS Found'
      'FROM TLProductSizes'
      'WHERE ProductID = :ProductID AND'
      #9'ShapeID = :ShapeID AND'
      #9'ShapeDescription = :ShapeDescription')
    Left = 874
    Top = 313
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SHAPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SHAPEDESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
