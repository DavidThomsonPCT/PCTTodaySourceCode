object frmSSProductChoices: TfrmSSProductChoices
  Left = 0
  Top = 0
  Caption = 'Product Choices'
  ClientHeight = 560
  ClientWidth = 583
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 583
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
    ExplicitWidth = 579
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
      Left = 308
      Top = 27
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'Pattern Type'
      FocusControl = edtPatternType
    end
    object Label5: TLabel
      Left = 309
      Top = 56
      Width = 64
      Height = 15
      Alignment = taRightJustify
      Caption = 'Book Match'
      FocusControl = edtBookMatch
    end
    object Label6: TLabel
      Left = 311
      Top = 85
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Dimensions'
      FocusControl = edtDimension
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
    object edtPatternType: TcxDBTextEdit
      Left = 379
      Top = 24
      DataBinding.DataField = 'PatternType'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 175
    end
    object edtBookMatch: TcxDBTextEdit
      Left = 379
      Top = 53
      DataBinding.DataField = 'BookMatch'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 175
    end
    object edtDimension: TcxDBTextEdit
      Left = 379
      Top = 82
      DataBinding.DataField = 'Dimension'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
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
    ExplicitHeight = 398
    object grdProductFinishes: TcxGrid
      Left = 1
      Top = 24
      Width = 265
      Height = 368
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 367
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
            Column = tvProductFinishesFinishType
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmSSProducts.styOddRow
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
        object tvProductFinishesFinishTypeID: TcxGridDBColumn
          DataBinding.FieldName = 'FinishTypeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProductFinishesFinishType: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'FinishType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvProductFinishesFinish: TcxGridDBColumn
          DataBinding.FieldName = 'Finish'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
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
    Left = 273
    Top = 161
    Width = 310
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
    ExplicitWidth = 306
    ExplicitHeight = 398
    object grdSizes: TcxGrid
      Left = 1
      Top = 24
      Width = 302
      Height = 368
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 298
      ExplicitHeight = 367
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
        Styles.ContentOdd = dmSSProducts.styOddRow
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
        object tvSizesThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 583
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 579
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
      Images = dmSSProducts.ButtonImageList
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
    Images = dmSSProducts.ButtonImageList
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
    Connection = dmSSProducts.conMPCS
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
      #9',P.PatternTypeID'
      #9',PT.Description AS PatternType'
      #9',MT.BookMatchID'
      #9',P.DimensionID'
      #9',BM.Description AS BookMatch'
      #9',D.Description AS Dimension'
      #9',PG.Description AS PricingGroup'
      'FROM SSProducts P'
      #9'LEFT OUTER JOIN SSMaterialTYpes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN SSPatternTypes PT ON PT.ID = P.PatternTypeID'
      #9'LEFT OUTER JOIN SSBookMatches BM ON BM.ID = MT.BookMatchID'
      #9'LEFT OUTER JOIN SSDimensions D ON D.ID = MT.DimensionID'
      #9'LEFT OUTER JOIN SSPricingGroup PG ON PG.ID = P.PricingGroupID'
      'WHERE P.ID = :ProductID')
    Left = 176
    Top = 120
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
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT F.ID AS FinishID'
      #9',T.ID AS FinishTypeID'
      #9',T.Description AS FinishType'
      #9',F.Description AS Finish'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasFinish'
      'FROM SSFinishes F'
      #9'INNER JOIN SSFinishTypes T ON T.ID = F.FinishTypeID'
      
        #9'LEFT OUTER JOIN (SELECT * FROM SSProductFinishes WHERE ProductI' +
        'D = :ProductID) PF ON PF.FinishID = F.ID'
      'ORDER BY T.ID, F.Description')
    Left = 112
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
      ReadOnly = True
    end
    object datProductFinishesFinishTypeID: TFDAutoIncField
      FieldName = 'FinishTypeID'
      Origin = 'FinishTypeID'
      ReadOnly = True
    end
    object datProductFinishesFinishType: TStringField
      FieldName = 'FinishType'
      Origin = 'FinishType'
      Size = 150
    end
    object datProductFinishesFinish: TStringField
      FieldName = 'Finish'
      Origin = 'Finish'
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
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SSproductSizes'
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
    Left = 216
    Top = 120
  end
  object dsProductFinishes: TDataSource
    DataSet = datProductFinishes
    Left = 192
    Top = 231
  end
  object dsSizes: TDataSource
    DataSet = datSizes
    Left = 503
    Top = 279
  end
  object qryFinishes: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SSFinishes'
      '')
    Left = 192
    Top = 320
  end
  object qryFinishTypes: TFDQuery
    Connection = dmSSProducts.conMPCS
    Left = 192
    Top = 352
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 224
    Top = 320
  end
  object dsFinishTypes: TDataSource
    DataSet = qryFinishTypes
    Left = 224
    Top = 352
  end
  object cmdSaveProductFinishes: TFDCommand
    Connection = dmSSProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @FINISHID INT = :FinishID'
      'DECLARE @CHECKED BIT = :Checked'
      ''
      'IF @CHECKED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      
        '        INSERT INTO SSProductFinishes VALUES (@PRODUCTID, @FINIS' +
        'HID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      '       -- No Error Needed'
      #9'END CATCH'#9
      'END'
      'ELSE'
      'IF @CHECKED = 0'
      'BEGIN'
      
        #9'DELETE FROM SSProductFinishes WHERE ProductID = @PRODUCTID AND ' +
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
    Left = 353
    Top = 257
  end
  object qrySizeExists: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS AlreadyExists'
      'FROM SSProductSizes'
      'WHERE ProductID = :ProductID AND '
      #9'Length = :Length AND '
      #9'Width = :Width AND '
      #9'Thickness = :Thickness')
    Left = 337
    Top = 337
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
        Name = 'THICKNESS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
