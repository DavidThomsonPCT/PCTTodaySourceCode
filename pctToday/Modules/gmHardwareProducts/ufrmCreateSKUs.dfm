object frmCreateSKUs: TfrmCreateSKUs
  Left = 0
  Top = 0
  Caption = ' Create SKUs'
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
        OnEditing = tvSKUEditing
        DataController.DataSource = dsSKU
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmHardwareProducts.styOddRow
        object tvSKUID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUHardwareType: TcxGridDBColumn
          Caption = 'Type'
          DataBinding.FieldName = 'SKUHardwareType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSKUFinish: TcxGridDBColumn
          Caption = 'Finish'
          DataBinding.FieldName = 'SKUFinish'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSKUCenterToCenter: TcxGridDBColumn
          Caption = 'Center To Center'
          DataBinding.FieldName = 'SKUCenterToCenter'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSKUOverAll: TcxGridDBColumn
          Caption = 'Overall'
          DataBinding.FieldName = 'SKUOverall'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSKUDiscontinued: TcxGridDBColumn
          Caption = 'Discontinued Date'
          DataBinding.FieldName = 'DiscontinuedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 96
        end
        object tvSKUProductID: TcxGridDBColumn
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
        object tvSKUVendorID: TcxGridDBColumn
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
        object tvSKUProductFinishID: TcxGridDBColumn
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
        object tvSKUProductChoiceID: TcxGridDBColumn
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
        object tvSKUDiscontinuedBy: TcxGridDBColumn
          Caption = 'Discontinued By'
          DataBinding.FieldName = 'DiscontinuedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvSKUDiscontinuedReasonID: TcxGridDBColumn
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
        object tvSKULoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvSKULoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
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
      Images = dmHardwareProducts.ButtonImageList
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
        Top = 204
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
        Top = 82
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsProduct
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Height = 113
        Width = 411
      end
      object edtWebSite: TcxDBHyperLinkEdit
        Left = 96
        Top = 201
        DataBinding.DataField = 'WebSite'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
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
        TabOrder = 3
        Width = 200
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
          DataController.DataSource = dsChoices
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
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
          object tvSizesLength: TcxGridDBColumn
            Caption = 'Center To Center'
            DataBinding.FieldName = 'CenterToCenter'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvSizesWidth: TcxGridDBColumn
            DataBinding.FieldName = 'Overall'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvSizesHardwareType: TcxGridDBColumn
            Caption = 'Hardware Type'
            DataBinding.FieldName = 'HardwareTypeID'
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
            Properties.ListSource = dsHardwareTypes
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
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      ''
      'SELECT P.ID'
      #9',P.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',P.ProductName'
      #9',P.ProductDescription'
      #9',P.WebSite'
      'FROM Products P'
      #9'LEFT OUTER JOIN mpcs.dbo.Vendor V ON V.VendorID = P.VendorID'
      'WHERE P.ID = :ProductID')
    Left = 208
    Top = 192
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
    Left = 264
    Top = 192
  end
  object qryProductFinishes: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'SELECT PF.ProductID'
      #9',PF.HardwareFinishID'
      #9',HF.Description AS Finish'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasFinish'
      'FROM ProductFinishes PF'
      #9'INNER JOIN HardwareFinishes HF ON HF.ID = PF.HardwareFinishID'
      'WHERE PF.ProductID = @PRODUCTID'
      '')
    Left = 623
    Top = 230
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object alDB: TActionList
    Images = dmHardwareProducts.ButtonImageList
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
  object datChoices: TFDQuery
    OnNewRecord = datChoicesNewRecord
    CachedUpdates = True
    Connection = dmHardwareProducts.conHardware
    SQL.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'SELECT * '
      'FROM ProductChoices'
      'WHERE ProductID = @PRODUCTID')
    Left = 836
    Top = 138
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object datChoicesID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object datChoicesProductID: TIntegerField
      FieldName = 'ProductID'
      Origin = 'ProductID'
    end
    object datChoicesThisOne: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'ThisOne'
    end
    object datChoicesHardwareTypeID: TIntegerField
      FieldName = 'HardwareTypeID'
      Origin = 'HardwareTypeID'
    end
    object datChoicesCenterToCenter: TFloatField
      FieldName = 'CenterToCenter'
      Origin = 'CenterToCenter'
    end
    object datChoicesOverall: TFloatField
      FieldName = 'Overall'
      Origin = 'Overall'
    end
  end
  object dsChoices: TDataSource
    DataSet = datChoices
    Left = 916
    Top = 138
  end
  object dsSKU: TDataSource
    DataSet = datSKUs
    Left = 130
    Top = 447
  end
  object datSKUs: TFDQuery
    OnNewRecord = datSKUsNewRecord
    CachedUpdates = True
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.UpdateTableName = 'Hardware.dbo.SKUs'
    SQL.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'SELECT S.*'
      'FROM SKUs S'
      ' WHERE S.ProductID = @PRODUCTID')
    Left = 72
    Top = 447
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
    object datSKUsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datSKUsProductID: TIntegerField
      FieldName = 'ProductID'
      Origin = 'ProductID'
    end
    object datSKUsVendorID: TIntegerField
      FieldName = 'VendorID'
      Origin = 'VendorID'
    end
    object datSKUsProductFinishID: TIntegerField
      FieldName = 'ProductFinishID'
      Origin = 'ProductFinishID'
    end
    object datSKUsProductChoiceID: TIntegerField
      FieldName = 'ProductChoiceID'
      Origin = 'ProductChoiceID'
    end
    object datSKUsDiscontinuedDate: TSQLTimeStampField
      FieldName = 'DiscontinuedDate'
      Origin = 'DiscontinuedDate'
    end
    object datSKUsDiscontinuedBy: TStringField
      FieldName = 'DiscontinuedBy'
      Origin = 'DiscontinuedBy'
      Size = 50
    end
    object datSKUsDiscontinuedReasonID: TIntegerField
      FieldName = 'DiscontinuedReasonID'
      Origin = 'DiscontinuedReasonID'
    end
    object datSKUsLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datSKUsLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datSKUsSKUFinish: TStringField
      FieldKind = fkLookup
      FieldName = 'SKUFinish'
      LookupDataSet = qrySKUFinishes
      LookupKeyFields = 'HardwareFinishID'
      LookupResultField = 'Finish'
      KeyFields = 'ProductFinishID'
      Lookup = True
    end
    object datSKUsSKUCenterToCenter: TFloatField
      FieldKind = fkLookup
      FieldName = 'SKUCenterToCenter'
      LookupDataSet = qrySKUChoices
      LookupKeyFields = 'ID'
      LookupResultField = 'CenterToCenter'
      KeyFields = 'ProductChoiceID'
      Lookup = True
    end
    object datSKUsSKUOverall: TFloatField
      FieldKind = fkLookup
      FieldName = 'SKUOverall'
      LookupDataSet = qrySKUChoices
      LookupKeyFields = 'ID'
      LookupResultField = 'Overall'
      KeyFields = 'ProductChoiceID'
      Lookup = True
    end
    object datSKUsSKUHardwareType: TStringField
      FieldKind = fkLookup
      FieldName = 'SKUHardwareType'
      LookupDataSet = qrySKUChoices
      LookupKeyFields = 'ID'
      LookupResultField = 'HardwareType'
      KeyFields = 'ProductChoiceID'
      Lookup = True
    end
  end
  object qrySKUFinishes: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PF.*'
      #9',HF.Description AS Finish'
      'FROM ProductFinishes PF'
      #9'INNER JOIN HardwareFinishes HF ON HF.ID = PF.HardwareFinishID'
      'WHERE PF.ProductID = :ProductID')
    Left = 608
    Top = 481
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSKUFinishes: TDataSource
    DataSet = qrySKUFinishes
    Left = 608
    Top = 537
  end
  object qrySKUChoices: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PC.*'
      #9',HT.Description AS HardwareType'
      'FROM ProductChoices PC'
      #9'LEFT OUTER JOIN HardwareTypes HT ON HT.ID = PC.HardwareTypeID'
      'WHERE PC.ProductID = :ProductID')
    Left = 728
    Top = 537
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSKUChoices: TDataSource
    DataSet = qrySKUChoices
    Left = 728
    Top = 585
  end
  object qryHardwareTypes: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM HardwareTypes'
      'ORDER BY Description')
    Left = 865
    Top = 209
  end
  object dsHardwareTypes: TDataSource
    DataSet = qryHardwareTypes
    Left = 865
    Top = 265
  end
end
