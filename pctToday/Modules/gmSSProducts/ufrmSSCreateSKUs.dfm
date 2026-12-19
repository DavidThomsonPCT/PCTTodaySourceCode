object frmSSCreateSKUs: TfrmSSCreateSKUs
  Left = 0
  Top = 0
  Caption = 'Solid Surface Create SKUs'
  ClientHeight = 801
  ClientWidth = 1102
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
    Width = 1102
    Height = 464
    Align = alClient
    Buttons = []
    Caption = 'SKU Info'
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
      Width = 1094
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
        Styles.ContentOdd = dmSSProducts.styOddRow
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
        object tvSKUPatternTypeID: TcxGridDBColumn
          Caption = 'Pattern Type ID'
          DataBinding.FieldName = 'PatternTypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUBookMatchID: TcxGridDBColumn
          Caption = 'Book Match ID'
          DataBinding.FieldName = 'BookMatchID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUPatternType: TcxGridDBColumn
          Caption = 'Pattern Type'
          DataBinding.FieldName = 'PatternTypeID'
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
          Properties.ListSource = dsPatternTypes
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvSKUBookMatch: TcxGridDBColumn
          Caption = 'Book Match '
          DataBinding.FieldName = 'BookMatchID'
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
          Properties.ListSource = dsBookMatches
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSKULength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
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
        object tvSKUCustom: TcxGridDBColumn
          Caption = 'Custom Material'
          DataBinding.FieldName = 'Custom'
          DataBinding.IsNullValueType = True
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
            end>
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvSKUComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 323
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
    Width = 1102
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
    Width = 1102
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
      object Label4: TLabel
        Left = 313
        Top = 27
        Width = 65
        Height = 15
        Alignment = taRightJustify
        Caption = 'Pattern Type'
      end
      object Label5: TLabel
        Left = 314
        Top = 56
        Width = 64
        Height = 15
        Alignment = taRightJustify
        Caption = 'Book Match'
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
      object Label9: TLabel
        Left = 316
        Top = 85
        Width = 62
        Height = 15
        Alignment = taRightJustify
        Caption = 'Dimensions'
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
      object edtPatternType: TcxDBTextEdit
        Left = 384
        Top = 24
        DataBinding.DataField = 'PatternType'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 123
      end
      object edtBookMatch: TcxDBTextEdit
        Left = 384
        Top = 53
        DataBinding.DataField = 'BookMatch'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 123
      end
      object edtDimension: TcxDBTextEdit
        Left = 384
        Top = 82
        DataBinding.DataField = 'Dimension'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 123
      end
    end
    object pnlFinishes: TJvCaptionPanel
      Left = 529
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
        Top = 27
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
      Left = 793
      Top = 1
      Width = 308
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
        Width = 300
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
          Styles.ContentOdd = dmSSProducts.styOddRow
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
            Properties.DisplayFormat = '0.00'
            HeaderAlignmentHorz = taCenter
          end
          object tvSizesWidth: TcxGridDBColumn
            DataBinding.FieldName = 'Width'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '0.00'
            HeaderAlignmentHorz = taCenter
          end
          object tvSizesThickness: TcxGridDBColumn
            DataBinding.FieldName = 'Thickness'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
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
        Width = 300
        Height = 25
        Action = acCreateSKUs
        Align = alBottom
        TabOrder = 1
      end
    end
  end
  object qryProduct: TFDQuery
    AfterPost = qryProductAfterPost
    Connection = dmSSProducts.conMPCS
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
      #9',DM.Description AS Dimension'
      #9',P.PricingGroupID'
      #9',P.PatternTypeID'
      #9',PT.Description AS PatternType'
      #9',BM.Description AS BookMatch'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      'FROM SSProducts P'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN SSMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN SSDimensions DM ON DM.ID = MT.DimensionID'
      #9'LEFT OUTER JOIN SSBookMatches BM ON BM.ID = MT.BookMatchID'
      #9'LEFT OUTER JOIN SSPatternTypes PT ON PT.ID = P.PatternTypeID'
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
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT F.ID AS FinishID'
      #9',T.ID AS FinishTypeID'
      #9',T.Description AS FinishType'
      #9',F.Description AS Finish'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasFinish'
      'FROM SSFinishes F'
      #9'INNER JOIN SSFinishTypes T ON T.ID = F.FinishTypeID'
      
        #9'INNER JOIN (SELECT * FROM SSProductFinishes WHERE ProductID = :' +
        'ProductID) PF ON PF.FinishID = F.ID'
      'ORDER BY T.ID, F.Description')
    Left = 623
    Top = 230
    ParamData = <
      item
        Name = 'PRODUCTID'
        ParamType = ptInput
      end>
  end
  object alDB: TActionList
    Images = dmSSProducts.ButtonImageList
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
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT '#9'ID'
      #9',ProductID'
      #9',Length'
      #9',Width'
      #9',Thickness'
      'FROM SSproductSizes'
      'WHERE ProductID = :ProductID')
    Left = 884
    Top = 138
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
    object datSizesLength: TBCDField
      FieldName = 'Length'
      Origin = 'Length'
      Precision = 10
      Size = 3
    end
    object datSizesWidth: TBCDField
      FieldName = 'Width'
      Origin = 'Width'
      Precision = 10
      Size = 3
    end
    object datSizesThickness: TStringField
      FieldName = 'Thickness'
      Origin = 'Thickness'
    end
    object datSizesThisOne: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'ThisOne'
    end
  end
  object dsSizes: TDataSource
    DataSet = datSizes
    Left = 916
    Top = 138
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
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SSSKUs S'
      #9'LEFT OUTER JOIN SSBookMatches BM ON BM.ID = S.BookMatchID'
      #9'LEFT OUTER JOIN SSPatternTypes PT ON PT.ID = S.PatternTypeID'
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
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SSFinishes')
    Left = 592
    Top = 457
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 592
    Top = 513
  end
  object qryPatternTypes: TFDQuery
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SSPatternTypes')
    Left = 656
    Top = 457
  end
  object dsPatternTypes: TDataSource
    DataSet = qryPatternTypes
    Left = 656
    Top = 513
  end
  object qryBookMatches: TFDQuery
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SSBookMatches')
    Left = 720
    Top = 457
  end
  object dsBookMatches: TDataSource
    DataSet = qryBookMatches
    Left = 720
    Top = 513
  end
  object qryWasteFactor: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PT.WasteFactor'
      'FROM SSProducts P'
      #9'INNER JOIN SSPatternTypes PT ON PT.ID = P.PatternTypeID'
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
