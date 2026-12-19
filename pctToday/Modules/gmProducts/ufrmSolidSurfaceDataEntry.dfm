object frmSolidSurfaceDataEntry: TfrmSolidSurfaceDataEntry
  Left = 0
  Top = 0
  Caption = 'Solid Surface Data Entry'
  ClientHeight = 687
  ClientWidth = 883
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 265
    Width = 883
    Height = 422
    Align = alClient
    Buttons = []
    Caption = 'SKU'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 867
    object grdSKU: TcxGrid
      Left = 1
      Top = 24
      Width = 875
      Height = 391
      Align = alClient
      TabOrder = 0
      ExplicitLeft = -2
      object tvSKU: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsSKU
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        object tvSKURecId: TcxGridDBColumn
          DataBinding.FieldName = 'RecId'
          Visible = False
        end
        object tvSKUProductNameID: TcxGridDBColumn
          Caption = 'Product Name'
          DataBinding.FieldName = 'ProductNameID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'ProductNameID'
          Properties.ListColumns = <
            item
              FieldName = 'ProductName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsProductName
          Properties.OnNewLookupDisplayText = tvSKUProductNameIDPropertiesNewLookupDisplayText
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
        object tvSKUProductID: TcxGridDBColumn
          Caption = 'PDS Product ID'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKULength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUSQFT: TcxGridDBColumn
          DataBinding.FieldName = 'SQFT'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUSQFTCost: TcxGridDBColumn
          Caption = 'SQFT Cost'
          DataBinding.FieldName = 'SQFTCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUSlabCost: TcxGridDBColumn
          Caption = 'Slab Cost'
          DataBinding.FieldName = 'SlabCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUFinishTypeID: TcxGridDBColumn
          Caption = 'Finish'
          DataBinding.FieldName = 'FinishTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'FinishTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'FinishType'
            end>
          Properties.ListSource = dsSKUFinish
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSKUVendorGroupID: TcxGridDBColumn
          Caption = 'Vendor Group'
          DataBinding.FieldName = 'VendorGroupID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'VendorGroupID'
          Properties.ListColumns = <
            item
              FieldName = 'VendorGroupName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsVendorGroup
          Properties.OnNewLookupDisplayText = tvSKUVendorGroupIDPropertiesNewLookupDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSKUBookMatch: TcxGridDBColumn
          Caption = 'Book Match'
          DataBinding.FieldName = 'BookMatch'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Yes'
            'No'
            'N/A')
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvSKU: TcxGridLevel
        GridView = tvSKU
      end
    end
  end
  object pnlToolTop: TPanel
    Left = 0
    Top = 0
    Width = 883
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 867
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 144
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProducts.ButtonImageList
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
  object pnlProduct: TPanel
    Left = 0
    Top = 41
    Width = 883
    Height = 224
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 867
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 296
      Height = 222
      Align = alLeft
      Buttons = []
      Caption = 'Product'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label1: TLabel
        Left = 51
        Top = 191
        Width = 34
        Height = 13
        Caption = 'Vendor'
      end
      object Label16: TLabel
        Left = 21
        Top = 29
        Width = 64
        Height = 13
        Caption = 'Product Type'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label18: TLabel
        Left = 30
        Top = 165
        Width = 55
        Height = 13
        Caption = 'Book Match'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 18
        Top = 137
        Width = 67
        Height = 13
        Caption = 'Product Name'
      end
      object Label5: TLabel
        Left = 20
        Top = 56
        Width = 65
        Height = 13
        Caption = 'Manufacturer'
      end
      object Label6: TLabel
        Left = 34
        Top = 83
        Width = 46
        Height = 13
        Caption = 'Collection'
      end
      object Label7: TLabel
        Left = 51
        Top = 110
        Width = 29
        Height = 13
        Caption = 'Group'
      end
      object edtVendor: TcxDBLookupComboBox
        Left = 91
        Top = 188
        DataBinding.DataField = 'VendorID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'VendorID'
        Properties.ListColumns = <
          item
            FieldName = 'CompanyName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsVendor
        Properties.OnChange = edtVendorPropertiesChange
        TabOrder = 5
        Width = 175
      end
      object edtProductType: TcxDBLookupComboBox
        Left = 91
        Top = 26
        DataBinding.DataField = 'ProductTypeID'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ProductTypeID'
        Properties.ListColumns = <
          item
            FieldName = 'ProductTypeName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProductType
        Properties.OnChange = edtProductTypePropertiesChange
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Width = 175
      end
      object edtProductName: TcxDBLookupComboBox
        Left = 91
        Top = 134
        DataBinding.DataField = 'ProductNameID'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ProductNameID'
        Properties.ListColumns = <
          item
            FieldName = 'ProductName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProductName
        Properties.OnChange = edtProductNamePropertiesChange
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 4
        Width = 175
      end
      object edtManufacturer: TcxDBLookupComboBox
        Left = 91
        Top = 53
        DataBinding.DataField = 'ManufacturerID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'ManufacturerID'
        Properties.ListColumns = <
          item
            FieldName = 'ManufacturerName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsManufacturer
        Properties.OnChange = edtManufacturerPropertiesChange
        TabOrder = 1
        Width = 175
      end
      object edtCollections: TcxDBLookupComboBox
        Left = 91
        Top = 80
        DataBinding.DataField = 'CollectionID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'CollectionID'
        Properties.ListColumns = <
          item
            FieldName = 'CollectionName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsCollections
        Properties.OnChange = edtCollectionsPropertiesChange
        TabOrder = 2
        Width = 175
      end
      object edtGroups: TcxDBLookupComboBox
        Left = 91
        Top = 107
        DataBinding.DataField = 'GroupID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'GroupID'
        Properties.ListColumns = <
          item
            FieldName = 'GroupName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsGroups
        Properties.OnChange = edtGroupsPropertiesChange
        TabOrder = 3
        Width = 175
      end
      object edtBookMatch: TcxComboBox
        Left = 91
        Top = 161
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'N/A'
          'Yes'
          'No')
        Properties.OnChange = edtBookMatchPropertiesChange
        TabOrder = 6
        Text = 'edtBookMatch'
        Width = 86
      end
    end
    object pnlFinishes: TJvCaptionPanel
      Left = 297
      Top = 1
      Width = 402
      Height = 222
      Align = alClient
      Buttons = []
      Caption = 'Finishes'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      ExplicitWidth = 416
      object cgFinishes: TcxCheckGroup
        Left = 1
        Top = 24
        Align = alClient
        Caption = 'Types'
        Properties.Columns = 3
        Properties.Items = <
          item
            Caption = 'Brushed'
            Tag = 6
          end
          item
            Caption = 'Flammed'
            Tag = 3
          end
          item
            Caption = 'Honed'
            Tag = 2
          end
          item
            Caption = 'Leather'
            Tag = 5
          end
          item
            Caption = 'Polished'
            Tag = 1
          end
          item
            Caption = 'Sandblasted'
            Tag = 4
          end>
        TabOrder = 0
        ExplicitWidth = 322
        Height = 191
        Width = 394
      end
    end
    object pnlSizes: TJvCaptionPanel
      Left = 699
      Top = 1
      Width = 183
      Height = 222
      Align = alRight
      Buttons = []
      Caption = 'Sizes'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdSize: TDBGrid
        Left = 12
        Top = 81
        Width = 153
        Height = 100
        DataSource = dsLengthWidth
        Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'RecId'
            Visible = False
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'Length'
            Title.Alignment = taCenter
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'Width'
            Title.Alignment = taCenter
            Visible = True
          end>
      end
      object btnCreateProducts: TButton
        Left = 12
        Top = 187
        Width = 153
        Height = 23
        Caption = 'Create Product SKU'
        TabOrder = 1
        OnClick = btnCreateProductsClick
      end
      object cgThickness: TcxCheckGroup
        Left = 1
        Top = 24
        Align = alTop
        Caption = 'Thickness'
        Properties.Columns = 2
        Properties.Items = <
          item
            Caption = '2 cm'
          end
          item
            Caption = '3 cm'
          end>
        TabOrder = 2
        ExplicitLeft = 4
        ExplicitTop = 26
        ExplicitWidth = 153
        Height = 49
        Width = 175
      end
    end
  end
  object dsProduct: TDataSource
    DataSet = mProduct
    Left = 344
    Top = 576
  end
  object dsVendor: TDataSource
    DataSet = qryVendor
    Left = 368
    Top = 496
  end
  object qryVendor: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT VendorID, CompanyName'#13#10'FROM vVendor'#13#10'ORDER BY CompanyName' +
      #13#10
    Parameters = <>
    Left = 368
    Top = 448
  end
  object qryProductType: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PT.ProductTypeID'#13#10#9',PT.ProductTypeName'#13#10#9',PT.MFGProces' +
      's'#13#10#9',PT.ProductSizeType'#13#10#9',PT.UOM'#13#10'FROM ProductType PT'#13#10'--'#9'INNER' +
      ' JOIN ProductName PN ON PN.ProductTypeID = PT.ProductTypeID'#13#10'--'#9 +
      'INNER JOIN ManufacturerProduct MP ON MP.ProductNameID = PN.Produ' +
      'ctNameID'#13#10'-- WHERE MP.ManufacturerID = :ManufacturerID'#13#10#13#10
    Parameters = <
      item
        Name = 'ManufacturerID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 472
    Top = 80
  end
  object dsProductType: TDataSource
    DataSet = qryProductType
    Left = 472
    Top = 144
  end
  object qryProductName: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' PN.ProductNameID'#13#10#9',PN.ProductName'#13#10#9',PN.Brochure'#13#10#9',' +
      'PN.WebSite'#13#10#9',PN.ProductTypeID'#13#10'FROM ProductName PN '#13#10#9'INNER JOI' +
      'N ProductType PT ON PT.ProductTypeID = PN.ProductTypeID'#13#10'WHERE P' +
      'N.ProductTypeID = :ProductTypeID'
    Parameters = <
      item
        Name = 'ProductTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 568
    Top = 80
  end
  object dsProductName: TDataSource
    DataSet = qryProductName
    Left = 568
    Top = 144
  end
  object dsSKU: TDataSource
    DataSet = cdsSKU
    Left = 538
    Top = 632
  end
  object qrySKUProductname: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'PN.ProductNameID'#13#10#9',PN.ProductName'#13#10'FROM ProductName PN' +
      #13#10
    Parameters = <>
    Left = 632
    Top = 376
  end
  object cmdInsertProductName: TADOCommand
    CommandText = 
      'DECLARE @PRODUCTTYPEID INT = :ProductTypeID'#13#10'DECLARE @PRODUCTNAM' +
      'E VARCHAR(250) = :ProductName'#13#10'DECLARE @FOUND INT'#13#10#13#10'SET @FOUND ' +
      '= (SELECT COUNT(*) FROM ProductName WHERE ProductName = @PRODUCT' +
      'NAME)'#13#10#13#10'IF @FOUND = 0'#13#10'BEGIN'#13#10#9'INSERT INTO ProductName (Product' +
      'Name, ProductTypeID) VALUES (@PRODUCTNAME, @PRODUCTTYPEID)'#13#10'END'#13 +
      #10
    Connection = dmProducts.conProducts
    Parameters = <
      item
        Name = 'ProductTypeID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductName'
        DataType = ftString
        Size = 250
        Value = Null
      end>
    Left = 88
    Top = 472
  end
  object qryVendorGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM VendorGroup '#13#10'WHERE VendorID = :VendorID'#13#10'ORDER ' +
      'BY SortOrder'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 383
  end
  object dsVendorGroup: TDataSource
    DataSet = qryVendorGroup
    Left = 296
    Top = 431
  end
  object cmdInsertVendorGroup: TADOCommand
    CommandText = 
      'DECLARE @VENDORID INT = :VendorID'#13#10'DECLARE @VENDORGROUPNAME VARC' +
      'HAR(250) = :VendorGroupName'#13#10'DECLARE @FOUND INT'#13#10#13#10'SET @FOUND = ' +
      '(SELECT COUNT(*) FROM VendorGroup WHERE VendorID = @VENDORID AND' +
      ' VendorGroupName = @VENDORGROUPNAME)'#13#10#13#10'IF @FOUND = 0'#13#10'BEGIN'#13#10#9'I' +
      'NSERT INTO VendorGroup (VendorGroupName, VendorID) VALUES (@VEND' +
      'ORGROUPNAME, @VENDORID)'#13#10'END'#13#10
    Connection = dmProducts.conProducts
    Parameters = <
      item
        Name = 'VendorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'VendorGroupName'
        DataType = ftString
        Size = 250
        Value = Null
      end>
    Left = 88
    Top = 520
  end
  object mLengthWidth: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 648
    Top = 96
    object mLengthWidthLength: TIntegerField
      FieldName = 'Length'
    end
    object mLengthWidthWidth: TIntegerField
      FieldName = 'Width'
    end
  end
  object dsLengthWidth: TDataSource
    DataSet = mLengthWidth
    Left = 776
    Top = 144
  end
  object qrySKUFinish: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ProductFinish'#13#10'ORDER BY FinishType'
    Parameters = <>
    Left = 488
    Top = 375
  end
  object dsSKUFinish: TDataSource
    DataSet = qrySKUFinish
    Left = 488
    Top = 423
  end
  object qryManufacturer: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Manufacturer'#13#10'ORDER BY ManufacturerName'
    Parameters = <>
    Left = 656
    Top = 456
  end
  object dsManufacturer: TDataSource
    DataSet = qryManufacturer
    Left = 656
    Top = 504
  end
  object qryCollections: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'MC.ManufacturerID'#13#10#9',MC.CollectionID'#13#10#9',C.CollectionNa' +
      'me'#13#10'FROM ManufacturerCollections MC'#13#10#9'INNER JOIN Collections C O' +
      'N C.CollectionID = MC.CollectionID'#13#10'WHERE MC.ManufacturerID = :M' +
      'anufacturerID'
    Parameters = <
      item
        Name = 'ManufacturerID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 144
    Top = 384
  end
  object dsCollections: TDataSource
    DataSet = qryCollections
    Left = 144
    Top = 432
  end
  object qryGroups: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'MC.ManufacturerID'#13#10#9',MC.GroupID'#13#10#9',C.GroupName'#13#10'FROM M' +
      'anufacturerGroups MC'#13#10#9'INNER JOIN Groups C ON C.GroupID = MC.Gro' +
      'upID'#13#10'WHERE MC.ManufacturerID = :ManufacturerID'
    Parameters = <
      item
        Name = 'ManufacturerID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 368
    Top = 80
  end
  object dsGroups: TDataSource
    DataSet = qryGroups
    Left = 368
    Top = 144
  end
  object cmdCreateDBSKU: TADOCommand
    CommandText = 
      'DECLARE @PRODUCTTYPEID INT = :ProductTypeID'#13#10'DECLARE @PRODUCTNAM' +
      'EID INT = :ProductNameID'#13#10'DECLARE @PRODUCTID INT = :ProductID'#13#10'D' +
      'ECLARE @THICKNESS DECIMAL(10,3) = :Thickness'#13#10'DECLARE @LENGTH IN' +
      'T = :Length'#13#10'DECLARE @WIDTH INT = :Width'#13#10'DECLARE @SBOOKMATCH VA' +
      'RCHAR(3) = :BookMatch'#13#10'DECLARE @FINISHTYPEID INT = :FinishTypeID' +
      #13#10#13#10'DECLARE @VENDORID INT = :VendorID'#13#10'DECLARE @SQFTCOST MONEY =' +
      ' :SQFTCost'#13#10'DECLARE @SLABCOST MONEY = :SlabCost'#13#10'DECLARE @VENDOR' +
      'GROUPID INT = :VendorGroupID'#13#10#13#10'DECLARE @MANUFACTURERID INT = :M' +
      'anufacturerID'#13#10'DECLARE @COLLECTIONID INT = :CollectionID'#13#10'DECLAR' +
      'E @GROUPID INT = :GroupID'#13#10#13#10'DECLARE @PRODUCT TABLE '#13#10#9'(ProductT' +
      'ypeID INT,'#13#10#9' ProductNameID INT,'#13#10#9' ProductID INT,'#13#10#9' Thickness ' +
      'DECIMAL(10,3),'#13#10#9' [Length] INT,'#13#10#9' Width INT,'#13#10#9' BookMatch BIT,'#13 +
      #10#9' FinishTypeID INT)'#13#10#13#10'DECLARE @PRICING TABLE'#13#10#9'(VendorID INT,'#13 +
      #10#9' ProductID INT,'#13#10#9' SQFTCost MONEY,'#13#10#9' SlabCost MONEY,'#13#10#9' Vendo' +
      'rGroupID INT)'#13#10#13#10'DECLARE @MANUFACTURER TABLE'#13#10#9'(ManufacturerID I' +
      'NT,'#13#10#9' ProductNameID INT)'#13#10#13#10'DECLARE @MANUFACTURERCOLLECTIONS TA' +
      'BLE'#13#10#9'(ManufacturerID INT,'#13#10#9' CollectionID INT)'#13#10#13#10'DECLARE @MANU' +
      'FACTURERGROUPS TABLE'#13#10#9'(ManufacturerID INT,'#13#10#9' GroupID INT)'#13#10#13#10'D' +
      'ECLARE @HASPRODUCT INT'#13#10'DECLARE @HASPRICING INT'#13#10'DECLARE @HASMAN' +
      'UFACTURER INT'#13#10'DECLARE @HASCOLLECTIONS INT '#13#10'DECLARE @HASGROUPS ' +
      'INT'#13#10#13#10'DECLARE @BOOKMATCH BIT'#13#10#13#10#13#10'SET @BOOKMATCH = '#13#10#9'(SELECT C' +
      'ASE '#13#10#9#9#9#9'WHEN @SBOOKMATCH = '#39'Yes'#39' THEN 1'#13#10#9#9#9#9'WHEN @SBOOKMATCH ' +
      '= '#39'No'#39' THEN 0'#13#10#9#9#9#9'ELSE NULL END)'#13#10#13#10'INSERT INTO @PRODUCT VALUES' +
      ' (@PRODUCTTYPEID, @PRODUCTNAMEID, @PRODUCTID, @THICKNESS, @LENGT' +
      'H, @WIDTH, @BOOKMATCH, @FINISHTYPEID)'#13#10#13#10'SELECT * FROM @PRODUCT'#13 +
      #10#13#10'INSERT INTO @MANUFACTURER VALUES (@MANUFACTURERID, @PRODUCTNA' +
      'MEID)'#13#10#13#10'SET @HASPRODUCT = (SELECT COUNT(*) FROM @PRODUCT)'#13#10'SET ' +
      '@HASMANUFACTURER = (SELECT COUNT(*) FROM @MANUFACTURER)'#13#10#13#10'/* IN' +
      'SERT SKU */'#13#10'IF (@HASPRODUCT > 0) AND (@PRODUCTID = 0)'#13#10'BEGIN'#13#10#9 +
      'MERGE Product su'#13#10#9'USING @PRODUCT sa ON su.ProductTypeID = sa.Pr' +
      'oductTypeID '#13#10#9#9'AND su.ProductNameID = sa.ProductNameID '#13#10#9#9'AND ' +
      'su.ProductID = sa.ProductID '#13#10#9#9'AND su.Thickness = sa.Thickness ' +
      #13#10#9#9'AND su.[Length] = sa.[Length] '#13#10#9#9'AND su.Width = sa.Width '#13#10 +
      #9#9'AND su.FinishTypeID = sa.FinishTypeID'#13#10#13#10#9'WHEN NOT MATCHED BY ' +
      'TARGET THEN '#13#10#9#9'INSERT (PRODUCTTYPEID, PRODUCTNAMEID, THICKNESS,' +
      ' LENGTH, WIDTH, BOOKMATCH, FINISHTYPEID, ProductLineID)'#13#10#9#9'VALUE' +
      'S (sa.PRODUCTTYPEID, sa.PRODUCTNAMEID, sa.THICKNESS, sa.LENGTH, ' +
      'sa.WIDTH, sa.BOOKMATCH, sa.FINISHTYPEID,2);'#13#10#13#10#9'SET @PRODUCTID =' +
      ' @@IDENTITY'#13#10'END'#13#10'/* UPDATE SKU */'#13#10'ELSE'#13#10'BEGIN'#13#10#9'MERGE Product ' +
      'su'#13#10#9'USING @PRODUCT sa ON su.ProductID = sa.ProductID '#13#10#9'WHEN MA' +
      'TCHED THEN'#13#10#9#9'UPDATE'#13#10#9#9#9'SET su.Thickness = sa.Thickness,'#13#10#9#9#9#9's' +
      'u.[Length] = sa.[length],'#13#10#9#9#9#9'su.BookMatch = sa.BookMatch,'#13#10#9#9#9 +
      #9'su.FinishTypeID = sa.FinishTypeID;'#13#10'END'#13#10#13#10'/* INSERT Pricing */' +
      #13#10'INSERT INTO @PRICING VALUES (@VENDORID, @PRODUCTID, @SQFTCOST,' +
      ' @SLABCOST, @VENDORGROUPID)'#13#10'SET @HASPRICING = (SELECT COUNT(*) ' +
      'FROM @PRICING)'#13#10#13#10'IF (@VENDORID <> 0) AND (@HASPRICING > 0)'#13#10'BEG' +
      'IN'#13#10#9'MERGE ProductVendors su'#13#10#9'USING @PRICING sa ON su.VendorID ' +
      '= sa.VendorID AND su.ProductID = sa.ProductID'#13#10#9'WHEN MATCHED THE' +
      'N'#13#10#9#9'UPDATE'#13#10#9#9#9'SET su.SQFTCost = sa.SQFTCost,'#13#10#9#9#9#9'su.SlabCost ' +
      '= sa.SlabCost,'#13#10#9#9#9#9'su.VendorGroupID = sa.VendorGroupID'#13#10#9'WHEN N' +
      'OT MATCHED BY TARGET THEN'#13#10#9#9'INSERT (VENDORID, PRODUCTID, SQFTCO' +
      'ST, SLABCOST, VENDORGROUPID)'#13#10#9#9'VALUES (sa.VENDORID, sa.PRODUCTI' +
      'D, sa.SQFTCOST, sa.SLABCOST, sa.VENDORGROUPID);'#13#10'END'#13#10#13#10'/* INSER' +
      'T Manufacturer Product */'#13#10'IF @MANUFACTURERID > 0'#13#10'BEGIN'#13#10#9'MERGE' +
      ' ManufacturerProduct su'#13#10#9'USING @MANUFACTURER sa ON su.Manufactu' +
      'rerID = sa.ManufacturerID AND su.ProductNameID = sa.ProductNameI' +
      'D'#13#10#13#10#9'WHEN NOT MATCHED BY TARGET THEN'#13#10#9#9'INSERT (ManufacturerID,' +
      ' ProductNameID)'#13#10#9#9'VALUES (sa.ManufacturerID, sa.ProductNameID);' +
      #13#10'END'#13#10#13#10'/* INSERT ManufacturerCollections */'#13#10'INSERT INTO @MANU' +
      'FACTURERCOLLECTIONS VALUES (@MANUFACTURERID, @COLLECTIONID)'#13#10#13#10'S' +
      'ET @HASCOLLECTIONS = (SELECT COUNT(*) FROM @MANUFACTURERCOLLECTI' +
      'ONS)'#13#10#13#10'IF (@HASCOLLECTIONS > 0) AND (@COLLECTIONID <> 0)'#13#10'BEGIN' +
      #13#10#9'MERGE ManufacturerCollections su'#13#10#9'USING @MANUFACTURERCOLLECT' +
      'IONS sa ON su.ManufacturerID = sa.ManufacturerID AND su.Collecti' +
      'onID = sa.CollectionID'#13#10#13#10#9'WHEN NOT MATCHED BY TARGET THEN'#13#10#9#9'IN' +
      'SERT (ManufacturerID, CollectionID)'#13#10#9#9'VALUES (sa.ManufacturerID' +
      ', sa.CollectionID);'#13#10'END'#13#10#13#10'/* INSERT ManufacturerGroups */'#13#10'INS' +
      'ERT INTO @MANUFACTURERGROUPS VALUES (@MANUFACTURERID, @GROUPID)'#13 +
      #10#13#10'SET @HASGROUPS = (SELECT COUNT(*) FROM @MANUFACTURERGROUPS)'#13#10 +
      #13#10'IF (@HASGROUPS > 0) AND (@GROUPID <> 0)'#13#10'BEGIN'#13#10#9'MERGE Manufac' +
      'turerGroups su'#13#10#9'USING @MANUFACTURERGroupS sa ON su.Manufacturer' +
      'ID = sa.ManufacturerID AND su.GroupID = sa.GroupID'#13#10#13#10#9'WHEN NOT ' +
      'MATCHED BY TARGET THEN'#13#10#9#9'INSERT (ManufacturerID, GroupID)'#13#10#9#9'VA' +
      'LUES (sa.ManufacturerID, sa.GroupID);'#13#10'END'
    Connection = dmProducts.conProducts
    Parameters = <
      item
        Name = 'ProductTypeID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductNameID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Thickness'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'Length'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Width'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'BookMatch'
        DataType = ftString
        Size = 3
        Value = Null
      end
      item
        Name = 'FinishTypeID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'VendorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'SQFTCost'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'SlabCost'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'VendorGroupID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ManufacturerID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'CollectionID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'GroupID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 88
    Top = 569
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 184
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save changes'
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
      Caption = 'New Product Name'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object qryProduct: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryProductAfterOpen
    CommandText = 
      'SELECT DISTINCT'#13#10#9'MPC.ManufacturerID'#13#10#9',MC.CollectionID'#13#10#9',MG.Gr' +
      'oupID'#13#10#9',PN.ProductTypeID'#13#10#9',PN.ProductNameID'#13#10#9',PV.VendorID'#13#10'FR' +
      'OM ProductName PN'#13#10#9'LEFT OUTER JOIN ProductType PT ON PT.Product' +
      'TypeID = PN.ProductTypeID'#13#10#9'LEFT OUTER JOIN ManufacturerProductC' +
      'ollection MPC ON MPC.ProductNameID = PN.ProductNameID'#13#10#9'LEFT OUT' +
      'ER JOIN ManufacturerCollections MC ON MC.ManufacturerID = MPC.Ma' +
      'nufacturerID AND MC.CollectionID = MPC.CollectionID'#13#10#9'LEFT OUTER' +
      ' JOIN ManufacturerProductGroup MPG ON MPG.ProductNameID = PN.Pro' +
      'ductNameID'#13#10#9'LEFT OUTER JOIN ManufacturerGroups MG ON MG.Manufac' +
      'turerID = MPG.ManufacturerID AND MG.GroupID = MPG.GroupID'#13#10#9'LEFT' +
      ' OUTER JOIN Product P ON P.ProductNameID = PN.ProductNameID'#13#10#9'LE' +
      'FT OUTER JOIN ProductVendors PV ON PV.ProductID = P.ProductID'#13#10'W' +
      'HERE PN.ProductNameID = :ProductNameID AND PT.ProductTypeID = :P' +
      'roductTypeID'
    Parameters = <
      item
        Name = 'ProductNameID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 256
    Top = 521
  end
  object qrySKU: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PRODUCTTYPEID INT = :ProductTypeID'#13#10'DECLARE @PRODUCTNAM' +
      'EID INT = :ProductNameID'#13#10'DECLARE @VENDORID INT = :VendorID'#13#10#13#10'I' +
      'F ISNULL(@VENDORID,0) > 0'#13#10'BEGIN'#13#10#9'SELECT '#13#10#9'   P.ProductNameID ' +
      #13#10#9'  ,P.ProductID '#13#10#9'  ,P.Thickness '#13#10#9'  ,P.Length '#13#10#9'  ,P.Width' +
      ' '#13#10#9'  ,PV.SQFTCost '#13#10#9'  ,PV.SlabCost '#13#10#9'  ,P.FinishTypeID '#13#10#9'  ,' +
      'PV.VendorGroupID '#13#10#9'  ,PV.VendorID'#13#10#9'  ,CASE WHEN P.BookMatch = ' +
      '1 THEN '#39'Yes'#39' WHEN P.BookMatch = 0 THEN '#39'No'#39' ELSE '#39'N/A'#39' END AS Bo' +
      'okMatch '#13#10#9'FROM Product P '#13#10#9'  LEFT OUTER JOIN ProductVendors PV' +
      ' ON PV.ProductID = P.ProductID '#13#10#9'WHERE ProductTypeID = @PRODUCT' +
      'TYPEID'#13#10#9' AND ProductNameID = @PRODUCTNAMEID'#13#10#9' AND VendorID = @' +
      'VENDORID'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SELECT '#13#10#9'   P.ProductNameID '#13#10#9'  ,' +
      'P.ProductID '#13#10#9'  ,P.Thickness '#13#10#9'  ,P.Length '#13#10#9'  ,P.Width '#13#10#9'  ' +
      ',PV.SQFTCost '#13#10#9'  ,PV.SlabCost '#13#10#9'  ,P.FinishTypeID '#13#10#9'  ,PV.Ven' +
      'dorGroupID '#13#10#9'  ,PV.VendorID'#13#10#9'  ,CASE WHEN P.BookMatch = 1 THEN' +
      ' '#39'Yes'#39' WHEN P.BookMatch = 0 THEN '#39'No'#39' ELSE '#39'N/A'#39' END AS BookMatc' +
      'h '#13#10#9'FROM Product P '#13#10#9'  LEFT OUTER JOIN ProductVendors PV ON PV' +
      '.ProductID = P.ProductID '#13#10#9'WHERE ProductTypeID = @PRODUCTTYPEID' +
      #13#10#9' AND ProductNameID = @PRODUCTNAMEID'#13#10'END'
    Parameters = <
      item
        Name = 'ProductTypeID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductNameID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'VendorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 256
    Top = 633
    object qrySKUProductNameID: TIntegerField
      FieldName = 'ProductNameID'
    end
    object qrySKUProductID: TAutoIncField
      FieldName = 'ProductID'
      ReadOnly = True
    end
    object qrySKUThickness: TBCDField
      FieldName = 'Thickness'
      Precision = 10
      Size = 3
    end
    object qrySKULength: TBCDField
      FieldName = 'Length'
      Precision = 10
      Size = 3
    end
    object qrySKUWidth: TBCDField
      FieldName = 'Width'
      Precision = 10
      Size = 3
    end
    object qrySKUSQFTCost: TBCDField
      FieldName = 'SQFTCost'
      Precision = 19
    end
    object qrySKUSlabCost: TBCDField
      FieldName = 'SlabCost'
      Precision = 19
    end
    object qrySKUFinishTypeID: TIntegerField
      FieldName = 'FinishTypeID'
    end
    object qrySKUVendorGroupID: TIntegerField
      FieldName = 'VendorGroupID'
    end
    object qrySKUVendorID: TIntegerField
      FieldName = 'VendorID'
    end
    object qrySKUBookMatch: TStringField
      FieldName = 'BookMatch'
      Size = 3
    end
  end
  object dspSKU: TDataSetProvider
    DataSet = qrySKU
    UpdateMode = upWhereKeyOnly
    Left = 344
    Top = 633
  end
  object cdsSKU: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSKU'
    OnCalcFields = cdsSKUCalcFields
    Left = 448
    Top = 633
    object cdsSKUProductNameID: TIntegerField
      FieldName = 'ProductNameID'
    end
    object cdsSKUProductID: TAutoIncField
      FieldName = 'ProductID'
      ReadOnly = True
    end
    object cdsSKUThickness: TBCDField
      FieldName = 'Thickness'
      Precision = 10
      Size = 3
    end
    object cdsSKULength: TBCDField
      FieldName = 'Length'
      Precision = 10
      Size = 3
    end
    object cdsSKUWidth: TBCDField
      FieldName = 'Width'
      Precision = 10
      Size = 3
    end
    object cdsSKUSQFTCost: TBCDField
      FieldName = 'SQFTCost'
      Precision = 19
    end
    object cdsSKUSlabCost: TBCDField
      FieldName = 'SlabCost'
      Precision = 19
    end
    object cdsSKUFinishTypeID: TIntegerField
      FieldName = 'FinishTypeID'
    end
    object cdsSKUVendorGroupID: TIntegerField
      FieldName = 'VendorGroupID'
    end
    object cdsSKUBookMatch: TStringField
      FieldName = 'BookMatch'
      Size = 3
    end
    object cdsSKUVendorID: TIntegerField
      FieldName = 'VendorID'
    end
    object cdsSKUSQFT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SQFT'
      Calculated = True
    end
  end
  object mProduct: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 256
    Top = 576
    object mProductManufacturerID: TIntegerField
      FieldName = 'ManufacturerID'
    end
    object mProductCollectionID: TIntegerField
      FieldName = 'CollectionID'
    end
    object mProductGroupID: TIntegerField
      FieldName = 'GroupID'
    end
    object mProductProductTypeID: TIntegerField
      FieldName = 'ProductTypeID'
    end
    object mProductProductNameID: TIntegerField
      FieldName = 'ProductNameID'
    end
    object mProductBookMatch: TBooleanField
      FieldName = 'BookMatch'
    end
    object mProductVendorID: TIntegerField
      FieldName = 'VendorID'
    end
  end
end
