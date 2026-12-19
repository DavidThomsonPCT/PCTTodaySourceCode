object frmProductChoices: TfrmProductChoices
  Left = 0
  Top = 0
  Caption = 'Product Choices'
  ClientHeight = 560
  ClientWidth = 703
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
    Width = 703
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
      Left = 48
      Top = 56
      Width = 77
      Height = 15
      Alignment = taRightJustify
      Caption = 'Product Name'
      FocusControl = edtProductName
    end
    object Label1: TLabel
      Left = 88
      Top = 27
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Vendor'
      FocusControl = edtVendor
    end
    object edtProductName: TcxDBTextEdit
      Left = 131
      Top = 53
      DataBinding.DataField = 'ProductName'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 379
    end
    object edtVendor: TcxDBTextEdit
      Left = 131
      Top = 24
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 379
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 313
    Height = 431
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
      Width = 305
      Height = 400
      Align = alClient
      TabOrder = 0
      object tvProductFinishes: TcxGridDBTableView
        DataController.DataSource = dsProductFinishes
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'FinishID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        OptionsBehavior.CellHints = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmHardwareProducts.styOddRow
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
          Width = 223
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
    Left = 313
    Top = 129
    Width = 390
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
    object grdChoices: TcxGrid
      Left = 1
      Top = 24
      Width = 382
      Height = 400
      Align = alClient
      TabOrder = 0
      object tvChoices: TcxGridDBTableView
        DataController.DataSource = dsProductChoices
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvChoicesCenterToCenter
          end>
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
        Styles.ContentOdd = dmHardwareProducts.styOddRow
        object tvChoicesProductID: TcxGridDBColumn
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChoicesHardwareSizeID: TcxGridDBColumn
          DataBinding.FieldName = 'HardwareSizeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChoicesCenterToCenter: TcxGridDBColumn
          Caption = 'Center To Center'
          DataBinding.FieldName = 'CenterToCenter'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvChoicesOverall: TcxGridDBColumn
          DataBinding.FieldName = 'Overall'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvChoicesHardwareType: TcxGridDBColumn
          Caption = 'Type'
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
          Width = 115
        end
      end
      object lvChoices: TcxGridLevel
        GridView = tvChoices
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 703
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
    end
  end
  object alDB: TActionList
    Images = dmHardwareProducts.ButtonImageList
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
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.VendorID'
      #9',V.CompanyName  AS Vendor'
      #9',P.ProductName'
      #9',P.ProductDescription'
      'FROM Products P'
      #9'LEFT OUTER JOIN mpcs.dbo.Vendor V ON V.VendorID = P.VendorID'
      'WHERE P.ID = :ProductID')
    Left = 176
    Top = 192
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 168
      end>
  end
  object datProductChoices: TFDQuery
    OnNewRecord = datProductChoicesNewRecord
    Connection = dmHardwareProducts.conHardware
    SQL.Strings = (
      'SELECT *'
      'FROM ProductChoices'
      'WHERE ProductID = :ProductID')
    Left = 367
    Top = 223
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datProductChoicesID: TFDAutoIncField
      FieldName = 'ID'
    end
    object datProductChoicesProductID: TIntegerField
      FieldName = 'ProductID'
    end
    object datProductChoicesHardwareTypeID: TIntegerField
      FieldName = 'HardwareTypeID'
    end
    object datProductChoicesCenterToCenter: TFloatField
      FieldName = 'CenterToCenter'
      Origin = 'CenterToCenter'
    end
    object datProductChoicesOverall: TFloatField
      FieldName = 'Overall'
      Origin = 'Overall'
    end
  end
  object dsProduct: TDataSource
    DataSet = qryProduct
    Left = 208
    Top = 192
  end
  object dsProductChoices: TDataSource
    DataSet = datProductChoices
    Left = 415
    Top = 223
  end
  object cmdSaveProductFinishes: TFDCommand
    Connection = dmHardwareProducts.conHardware
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @HARDWAREFINISHID INT = :HardwareFinishID'
      'DECLARE @CHECKED BIT = :Checked'
      ''
      'IF @CHECKED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9'INSERT INTO ProductFinishes VALUES (@PRODUCTID, @HARDWAREFINIS' +
        'HID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      '       -- No Error Needed'
      #9'END CATCH'#9
      'END'
      'ELSE'
      'IF @CHECKED = 0'
      'BEGIN'
      
        #9'DELETE FROM ProductFinishes WHERE ProductID = @PRODUCTID AND Ha' +
        'rdwareFinishID = @HARDWAREFINISHID'
      'END')
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HARDWAREFINISHID'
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
    Left = 185
    Top = 401
  end
  object qrySizeExists: TFDQuery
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
    Left = 449
    Top = 313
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
  object datProductFinishes: TFDQuery
    CachedUpdates = True
    Connection = dmHardwareProducts.conHardware
    SQL.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'SELECT F.ID AS FinishID'
      #9',F.Description AS Finish'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasFinish'
      'FROM HardwareFinishes F'
      
        #9'LEFT OUTER JOIN (SELECT * FROM ProductFinishes WHERE ProductID ' +
        '= @PRODUCTID) PF ON PF.HardwareFinishID = F.ID'
      'ORDER BY F.Description')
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
    end
    object datProductFinishesFinish: TStringField
      FieldName = 'Finish'
      Origin = 'Finish'
      Size = 300
    end
    object datProductFinishesHasFinish: TBooleanField
      FieldName = 'HasFinish'
      Origin = 'HasFinish'
    end
  end
  object dsProductFinishes: TDataSource
    DataSet = datProductFinishes
    Left = 112
    Top = 287
  end
  object qryFinishes: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM HardwareFinishes'
      '')
    Left = 192
    Top = 320
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 224
    Top = 320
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
    Left = 625
    Top = 289
  end
  object dsHardwareTypes: TDataSource
    DataSet = qryHardwareTypes
    Left = 625
    Top = 345
  end
end
