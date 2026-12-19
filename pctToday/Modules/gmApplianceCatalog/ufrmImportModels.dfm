object frmImportModels: TfrmImportModels
  Left = 0
  Top = 0
  Caption = 'Import Appliance Catalog'
  ClientHeight = 748
  ClientWidth = 1426
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlCutPaste: TJvCaptionPanel
    Left = 0
    Top = 151
    Width = 1426
    Height = 597
    Align = alClient
    Buttons = []
    Caption = 'Copy & Paste to Import'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 1
      Top = 302
      Width = 1418
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitTop = 313
      ExplicitWidth = 396
    end
    object grdImport: TcxGrid
      Left = 1
      Top = 305
      Width = 1418
      Height = 285
      Align = alClient
      TabOrder = 0
      object tvImport: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsImport
        DataController.KeyFieldNames = 'RecId'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvImportModel
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        Styles.Header = styHeader
        object tvImportRecId: TcxGridDBColumn
          DataBinding.FieldName = 'RecId'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportVendorID: TcxGridDBColumn
          Caption = 'Vendor ID'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvImportBrandID: TcxGridDBColumn
          Caption = 'Brand ID'
          DataBinding.FieldName = 'BrandID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvImportModel: TcxGridDBColumn
          DataBinding.FieldName = 'Model'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvImportApplianceType: TcxGridDBColumn
          Caption = 'Appliance Type'
          DataBinding.FieldName = 'TypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'ApplianceType'
            end>
          Properties.ListSource = dsType
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvImportSize: TcxGridDBColumn
          DataBinding.FieldName = 'Size'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvImportUMPR: TcxGridDBColumn
          DataBinding.FieldName = 'UMRP'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportPrecisionCost: TcxGridDBColumn
          DataBinding.FieldName = 'Cost'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportFreight: TcxGridDBColumn
          DataBinding.FieldName = 'Freight'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 75
        end
        object tvImportfSize: TcxGridDBColumn
          Caption = 'Size'
          DataBinding.FieldName = 'fSize'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvImportfCost: TcxGridDBColumn
          Caption = 'Dealer Cost'
          DataBinding.FieldName = 'fDealerCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvImportfUMRP: TcxGridDBColumn
          Caption = 'UMRP'
          DataBinding.FieldName = 'fUMRP'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvImportfInstall: TcxGridDBColumn
          Caption = 'Install'
          DataBinding.FieldName = 'fInstall'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvImportfDelivery: TcxGridDBColumn
          Caption = 'Delivery'
          DataBinding.FieldName = 'fDelivery'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvImportfFreight: TcxGridDBColumn
          Caption = 'Freight'
          DataBinding.FieldName = 'fFreight'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvImportCostStart: TcxGridDBColumn
          Caption = 'Cost Start'
          DataBinding.FieldName = 'CostStart'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvImportCostEnd: TcxGridDBColumn
          Caption = 'Cost Expire'
          DataBinding.FieldName = 'CostEnd'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvImportLink: TcxGridDBColumn
          DataBinding.FieldName = 'Link'
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
      end
      object lvImport: TcxGridLevel
        GridView = tvImport
      end
    end
    object pnlMemo: TPanel
      Left = 1
      Top = 24
      Width = 1418
      Height = 278
      Align = alTop
      TabOrder = 1
      DesignSize = (
        1418
        278)
      object Memo1: TMemo
        Left = 7
        Top = 13
        Width = 1402
        Height = 217
        Anchors = [akLeft, akTop, akRight, akBottom]
        Lines.Strings = (
          
            'Model'#9'Description'#9'Dealer Cost'#9'UMRP'#9'Install'#9'Delivery'#9'Freight  '#9' O' +
            'nline Link '
          
            'CL4850UFDID/S/T'#9'48" Classic French Door Refrigerator/Freezer wit' +
            'h Internal Dispenser'#9'$15,550.00'#9'$12,440.00'#9'$248.80'#9'150'#9'https://w' +
            'ww.subzero-wolf.com/sub-zero/full-size-refrigeration/builtin-ref' +
            'rigerators/48-inch-built-in-french-door-refrigerator-freezer-dis' +
            'penser'
          
            'CL4850UFDID/S/P'#9'48" Classic French Door Refrigerator/Freezer wit' +
            'h Internal Dispenser'#9'$15,550.00'#9'$12,440.00'#9'$248.80'#9'155'#9'https://w' +
            'ww.subzero-wolf.com/sub-zero/full-size-refrigeration/builtin-ref' +
            'rigerators/48-inch-built-in-french-door-refrigerator-freezer-dis' +
            'penser')
        ScrollBars = ssBoth
        TabOrder = 0
        WordWrap = False
        OnChange = Memo1Change
      end
      object btnImport: TButton
        Left = 7
        Top = 240
        Width = 105
        Height = 25
        Caption = 'Import >>>'
        Enabled = False
        TabOrder = 1
        OnClick = btnImportClick
      end
    end
  end
  object pnlPOInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1426
    Height = 110
    Align = alTop
    Buttons = []
    Caption = 'Appliance Catalog Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label3: TLabel
      Left = 29
      Top = 81
      Width = 49
      Height = 13
      Caption = 'Cost Start'
      FocusControl = edtCostStart
    end
    object Label4: TLabel
      Left = 200
      Top = 81
      Width = 48
      Height = 13
      Caption = 'Expiration'
      FocusControl = edtCostEnd
    end
    object Label1: TLabel
      Left = 44
      Top = 27
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vendor'
    end
    object Label2: TLabel
      Left = 50
      Top = 54
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Brand'
    end
    object Label5: TLabel
      Left = 365
      Top = 27
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Appliance Type'
    end
    object edtCostStart: TcxDBDateEdit
      Left = 84
      Top = 78
      DataBinding.DataField = 'CostStart'
      DataBinding.DataSource = dsCatalog
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 0
      Width = 80
    end
    object edtCostEnd: TcxDBDateEdit
      Left = 254
      Top = 78
      DataBinding.DataField = 'CostEnd'
      DataBinding.DataSource = dsCatalog
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 1
      Width = 80
    end
    object cbVendorID: TcxDBLookupComboBox
      Left = 84
      Top = 24
      DataBinding.DataField = 'VendorID'
      DataBinding.DataSource = dsCatalog
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'VendorID'
      Properties.ListColumns = <
        item
          FieldName = 'CompanyName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsVendor
      TabOrder = 2
      Width = 250
    end
    object cbBrand: TcxDBLookupComboBox
      Left = 84
      Top = 51
      DataBinding.DataField = 'BrandID'
      DataBinding.DataSource = dsCatalog
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Brand'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBrand
      TabOrder = 3
      Width = 250
    end
    object cbType: TcxDBLookupComboBox
      Left = 444
      Top = 24
      DataBinding.DataField = 'TypeID'
      DataBinding.DataSource = dsCatalog
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ApplianceType'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsType
      TabOrder = 4
      Width = 250
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 1426
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 152
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmApplianceCatalog.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
    end
  end
  object mImport: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 40
    Top = 248
    object mImportVendorID: TIntegerField
      FieldName = 'VendorID'
    end
    object mImportBrandID: TIntegerField
      FieldName = 'BrandID'
    end
    object mImportCostStart: TDateTimeField
      FieldName = 'CostStart'
    end
    object mImportCostEnd: TDateTimeField
      FieldName = 'CostEnd'
    end
    object mImportTypeID: TIntegerField
      FieldName = 'TypeID'
    end
    object mImportModel: TStringField
      FieldName = 'Model'
      Size = 150
    end
    object mImportDescription: TStringField
      FieldName = 'Description'
      Size = 500
    end
    object mImportDealerCost: TStringField
      FieldName = 'DealerCost'
    end
    object mImportUMRP: TStringField
      FieldName = 'UMRP'
    end
    object mImportInstall: TStringField
      FieldName = 'Install'
    end
    object mImportDelivery: TStringField
      FieldName = 'Delivery'
    end
    object mImportFreight: TStringField
      FieldName = 'Freight'
    end
    object mImportLink: TStringField
      FieldName = 'Link'
      Size = 250
    end
    object mImportSize: TStringField
      FieldName = 'Size'
    end
    object mImportfSize: TFloatField
      FieldName = 'fSize'
    end
    object mImportfUMRP: TFloatField
      FieldName = 'fUMRP'
    end
    object mImportfDealerCost: TFloatField
      FieldName = 'fDealerCost'
    end
    object mImportfFreight: TFloatField
      FieldName = 'fFreight'
    end
    object mImportfInstall: TFloatField
      FieldName = 'fInstall'
    end
    object mImportfDelivery: TFloatField
      FieldName = 'fDelivery'
    end
  end
  object dsImport: TDataSource
    DataSet = mImport
    Left = 72
    Top = 248
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 400
    Top = 298
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styHeader: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object dsCatalog: TDataSource
    DataSet = qryCatalog
    Left = 424
    Top = 96
  end
  object alDB: TActionList
    Images = dmApplianceCatalog.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 184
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
  object qryCatalog: TFDQuery
    CachedUpdates = True
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9' A.VendorID'
      #9',A.BrandID'
      #9',A.TypeID'
      #9',C.CostStart'
      #9',C.CostEnd'
      'FROM ApplianceCatalog A'
      
        #9'LEFT OUTER JOIN ApplianceCatalogCost C ON C.ApplianceCatalogID ' +
        '= A.ID'
      'WHERE A.ID = -1')
    Left = 392
    Top = 97
  end
  object qryVendor: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT VPL.VendorID, V.CompanyName'
      'FROM VendorProductLines VPL'
      #9'INNER JOIN Vendor V ON V.VendorID = VPL.VendorID'
      'WHERE VPL.ProductLineID = 2'
      'ORDER BY V.CompanyName')
    Left = 154
    Top = 297
  end
  object dsVendor: TDataSource
    DataSet = qryVendor
    Left = 152
    Top = 329
  end
  object qryBrand: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ApplianceCatalogBrand'
      'ORDER BY Brand')
    Left = 189
    Top = 297
  end
  object dsBrand: TDataSource
    DataSet = qryBrand
    Left = 189
    Top = 329
  end
  object updCatalog: TFDCommand
    Connection = dmApplianceCatalog.conMPCS
    CommandText.Strings = (
      'DECLARE @VENDORID INT = :VendorID'
      'DECLARE @BRANDID INT = :BrandID'
      'DECLARE @DEALERCOSTSTART DATETIME = :CostStart'
      'DECLARE @DEALERCOSTEND DATETIME = :CostEnd'
      'DECLARE @MODEL VARCHAR(150) = :Model'
      'DECLARE @TYPEID INT = :TypeID'
      'DECLARE @SIZE FLOAT = :Size'
      'DECLARE @DESCRIPTION VARCHAR(500) = :Description'
      'DECLARE @UMRP FLOAT = :UMRP'
      'DECLARE @DEALERCOST FLOAT = :DealerCost'
      'DECLARE @FREIGHT FLOAT = :Freight'
      'DECLARE @INSTALL FLOAT = :Install'
      'DECLARE @DELIVERY FLOAT = :Delivery'
      'DECLARE @LINK VARCHAR(250) = :Link'
      'DECLARE @LOGGEDBY VARCHAR(50) = :LoggedBy'
      'DECLARE @LOGGEDDATE DATETIME = :LoggedDate'
      ''
      'DECLARE @CATALOGID INT'
      'DECLARE @TYPEFOUND INT'
      'DECLARE @MODELFOUND INT'
      ''
      
        'SET @MODELFOUND = (SELECT COUNT(*) FROM ApplianceCatalog WHERE M' +
        'odel = @MODEL)'
      ''
      'IF @MODELFOUND = 0'
      'BEGIN'
      #9'INSERT INTO ApplianceCatalog VALUES '
      
        #9#9'(@MODEL,@VENDORID,@BRANDID,@TYPEID,@SIZE,@DESCRIPTION,@LINK,@L' +
        'OGGEDBY,@LOGGEDDATE)'
      ''
      #9'SET @CATALOGID = @@IDENTITY'
      'END'
      'ELSE'
      'BEGIN'
      
        #9'SET @CATALOGID = (SELECT ID FROM ApplianceCatalog WHERE Model =' +
        ' @MODEL)'
      'END'
      ''
      'INSERT INTO ApplianceCatalogCost VALUES'
      
        #9'(@CATALOGID,@UMRP,@DEALERCOST,NULL,@FREIGHT,@INSTALL,@DELIVERY,' +
        '@DEALERCOSTSTART,@DEALERCOSTEND,@LOGGEDBY,@LOGGEDDATE)'
      '')
    ParamData = <
      item
        Name = 'VENDORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BRANDID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COSTSTART'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COSTEND'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MODEL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SIZE'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'UMRP'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEALERCOST'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FREIGHT'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INSTALL'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DELIVERY'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LINK'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGGEDBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGGEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 273
    Top = 313
  end
  object qryType: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ApplianceCatalogType')
    Left = 225
    Top = 297
  end
  object dsType: TDataSource
    DataSet = qryType
    Left = 225
    Top = 329
  end
end
