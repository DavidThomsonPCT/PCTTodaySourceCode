object frmWDProductChoices: TfrmWDProductChoices
  Left = 0
  Top = 0
  Caption = 'Product Choices'
  ClientHeight = 560
  ClientWidth = 787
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
    Width = 787
    Height = 88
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
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 273
    Height = 431
    Align = alLeft
    Buttons = []
    Caption = 'Finish Attribute'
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
      Height = 400
      Align = alClient
      TabOrder = 0
      object tvProductFinishes: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProductFinishes
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'FinishAttributeID'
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
        Styles.ContentOdd = dmWDProducts.styOddRow
        object tvProductFinishesFinishAttributeID: TcxGridDBColumn
          DataBinding.FieldName = 'FinishAttributeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProductFinishesFinish: TcxGridDBColumn
          Caption = 'Finish Attribute'
          DataBinding.FieldName = 'Finish'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 154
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
    Top = 129
    Width = 514
    Height = 431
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
      Width = 506
      Height = 400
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
        Styles.ContentOdd = dmWDProducts.styOddRow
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
        object tvSizesSizing: TcxGridDBColumn
          DataBinding.FieldName = 'Sizing'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Exact'
            'Various')
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvSizesMinLength: TcxGridDBColumn
          Caption = 'Min Length'
          DataBinding.FieldName = 'MinLength'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = '0.0000'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSizesMaxLength: TcxGridDBColumn
          Caption = 'Max Length'
          DataBinding.FieldName = 'MaxLength'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = '0.0000'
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
    Width = 787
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
    end
  end
  object alDB: TActionList
    Images = dmWDProducts.ButtonImageList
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
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.VendorID'
      #9',V.CompanyName  AS Vendor'
      #9',P.ProductName'
      #9',P.Description'
      #9',PG.Description AS PricingGroup'
      'FROM WDProducts P'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN WDPricingGroup PG ON PG.ID = P.PricingGroupID'
      'WHERE P.ID = :ProductID')
    Left = 328
    Top = 72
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
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT F.ID AS FinishAttributeID'
      #9',F.Description AS Finish'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasFinish'
      'FROM WDFinishAttributes F'
      
        #9'LEFT OUTER JOIN (SELECT * FROM WDProductFinishAttributes WHERE ' +
        'ProductID = :ProductID) PF ON PF.FinishAttributeID = F.ID'
      'ORDER BY F.Description')
    Left = 104
    Top = 231
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9
      end>
    object datProductFinishesFinishAttributeID: TFDAutoIncField
      FieldName = 'FinishAttributeID'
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
    OnNewRecord = datSizesNewRecord
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM WDProductsizes'
      'WHERE ProductID = :ProductID')
    Left = 447
    Top = 287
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
    Left = 368
    Top = 72
  end
  object dsProductFinishes: TDataSource
    DataSet = datProductFinishes
    Left = 136
    Top = 231
  end
  object dsSizes: TDataSource
    DataSet = datSizes
    Left = 479
    Top = 287
  end
  object cmdSaveProductFinishes: TFDCommand
    Connection = dmWDProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @FINISHATTRIBUTEID INT = :FinishAttributeID'
      'DECLARE @CHECKED BIT = :Checked'
      ''
      'IF @CHECKED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      
        '        INSERT INTO WDProductFinishAttributes VALUES (@PRODUCTID' +
        ', @FINISHATTRIBUTEID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      '       -- No Error Needed'
      #9'END CATCH'#9
      'END'
      'ELSE'
      'IF @CHECKED = 0'
      'BEGIN'
      
        #9'DELETE FROM WDProductFinishAttributes WHERE ProductID = @PRODUC' +
        'TID AND FinishAttributeID =  @FINISHATTRIBUTEID'
      'END')
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FINISHATTRIBUTEID'
        ParamType = ptInput
      end
      item
        Name = 'CHECKED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 313
    Top = 313
  end
  object qrySizeExists: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS AlreadyExists'
      'FROM WDProductsizes'
      'WHERE ProductID = :ProductID AND '
      #9'Length = :Length AND '
      #9'Width = :Width AND '
      #9'ShapeID = :ShapeID')
    Left = 457
    Top = 345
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
end
