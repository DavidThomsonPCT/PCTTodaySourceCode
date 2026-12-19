object frmCPSKUDEF: TfrmCPSKUDEF
  Left = 2104
  Top = 53
  Caption = 'SKU DEF'
  ClientHeight = 504
  ClientWidth = 1249
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 734
    Top = 41
    Height = 463
    Align = alRight
    ExplicitLeft = 872
    ExplicitTop = 47
    ExplicitHeight = 464
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1249
    Height = 41
    Align = alTop
    TabOrder = 0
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
  object pnlRight: TPanel
    Left = 737
    Top = 41
    Width = 512
    Height = 463
    Align = alRight
    Caption = 'pnlRight'
    TabOrder = 1
    object pnlSKUCost: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 510
      Height = 461
      Align = alClient
      Buttons = []
      Caption = 'SKU Cost'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdCosts: TcxGrid
        Left = 1
        Top = 24
        Width = 502
        Height = 430
        Align = alClient
        TabOrder = 0
        object tvCosts: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvCostsEditing
          DataController.DataSource = dsCosts
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Cost'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmCPProducts.styOddRow
          object tvCostsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
            Width = 55
          end
          object tvCostsSKUID: TcxGridDBColumn
            DataBinding.FieldName = 'SKUID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCostsSlabCost: TcxGridDBColumn
            Caption = 'Slab Cost'
            DataBinding.FieldName = 'SlabCost'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 85
          end
          object tvCostsSQFTCost: TcxGridDBColumn
            Caption = 'SQFT Cost'
            DataBinding.FieldName = 'SQFTCost'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvCostsExpireDate: TcxGridDBColumn
            Caption = 'Expire Date'
            DataBinding.FieldName = 'ExpireDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvCostsEffectiveDate: TcxGridDBColumn
            Caption = 'Effective Date'
            DataBinding.FieldName = 'EffectiveDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvCostsComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 307
          end
          object tvCostsLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCostsLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object lvCosts: TcxGridLevel
          GridView = tvCosts
        end
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 734
    Height = 463
    Align = alClient
    Caption = 'pnlMain'
    TabOrder = 2
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 732
      Height = 117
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
      object Label12: TLabel
        Left = 57
        Top = 56
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'Product Name'
        FocusControl = edtProductName
      end
      object Label13: TLabel
        Left = 90
        Top = 27
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Vendor'
        FocusControl = edtVendor
      end
      object Label14: TLabel
        Left = 59
        Top = 85
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Material Type'
        FocusControl = edtMaterialType
      end
      object Label15: TLabel
        Left = 411
        Top = 27
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'Collection'
        FocusControl = edtShape
      end
      object Label16: TLabel
        Left = 369
        Top = 54
        Width = 88
        Height = 13
        Alignment = taRightJustify
        Caption = 'Construction Type'
        FocusControl = edtConstructionType
      end
      object edtProductName: TcxDBTextEdit
        Left = 130
        Top = 53
        DataBinding.DataField = 'ProductName'
        DataBinding.DataSource = dsProducts
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 200
      end
      object edtVendor: TcxDBTextEdit
        Left = 130
        Top = 24
        DataBinding.DataField = 'Vendor'
        DataBinding.DataSource = dsProducts
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 200
      end
      object edtMaterialType: TcxDBTextEdit
        Left = 130
        Top = 82
        DataBinding.DataField = 'MaterialType'
        DataBinding.DataSource = dsProducts
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 200
      end
      object edtShape: TcxDBTextEdit
        Left = 463
        Top = 24
        DataBinding.DataField = 'Shape'
        DataBinding.DataSource = dsProducts
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 175
      end
      object edtConstructionType: TcxDBTextEdit
        Left = 463
        Top = 51
        DataBinding.DataField = 'ConstructionType'
        DataBinding.DataSource = dsProducts
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 175
      end
    end
    object pnlCPProducts: TJvCaptionPanel
      Left = 1
      Top = 118
      Width = 732
      Height = 344
      Align = alClient
      Buttons = []
      Caption = 'SKU'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object Label6: TLabel
        Left = 283
        Top = 83
        Width = 50
        Height = 13
        Caption = 'Comments'
        FocusControl = mComments
      end
      object Label7: TLabel
        Left = 47
        Top = 56
        Width = 33
        Height = 13
        Alignment = taRightJustify
        Caption = 'Length'
        FocusControl = edtLength
      end
      object Label8: TLabel
        Left = 52
        Top = 83
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'Width'
        FocusControl = edtWidth
      end
      object Label9: TLabel
        Left = 50
        Top = 110
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'Shape'
      end
      object Label10: TLabel
        Left = 15
        Top = 137
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Waste Factor'
        FocusControl = edtWasteFactor
      end
      object Label11: TLabel
        Left = 490
        Top = 29
        Width = 87
        Height = 13
        Alignment = taRightJustify
        Caption = 'Discontinued Date'
        FocusControl = edtDiscontinued
      end
      object Label3: TLabel
        Left = 55
        Top = 29
        Width = 25
        Height = 13
        Alignment = taRightJustify
        Caption = 'Color'
      end
      object mComments: TcxDBMemo
        Left = 339
        Top = 80
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsSKU
        TabOrder = 4
        Height = 79
        Width = 369
      end
      object edtLength: TcxDBCurrencyEdit
        Left = 86
        Top = 53
        DataBinding.DataField = 'Length'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 2
        Width = 75
      end
      object edtWidth: TcxDBCurrencyEdit
        Left = 86
        Top = 80
        DataBinding.DataField = 'Width'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 3
        Width = 75
      end
      object edtWasteFactor: TcxDBCurrencyEdit
        Left = 86
        Top = 134
        DataBinding.DataField = 'WasteFactor'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 1
        Width = 75
      end
      object edtDiscontinued: TcxDBDateEdit
        Left = 583
        Top = 26
        DataBinding.DataField = 'Discontinued'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 5
        OnEnter = edtDiscontinuedEnter
        Width = 125
      end
      object cbColorID: TcxDBLookupComboBox
        Left = 86
        Top = 26
        DataBinding.DataField = 'ColorID'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ColorID'
        Properties.ListColumns = <
          item
            FieldName = 'Color'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSKUProductColors
        TabOrder = 0
        Width = 107
      end
      object pnlLocation: TJvCaptionPanel
        Left = 1
        Top = 163
        Width = 724
        Height = 174
        Align = alBottom
        Buttons = []
        Caption = 'Showroom Location'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 6
        object grdLocations: TcxGrid
          Left = 1
          Top = 24
          Width = 716
          Height = 143
          Align = alClient
          TabOrder = 0
          object tvLocations: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsLocations
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmCPProducts.styOddRow
            object tvLocationsID: TcxGridDBColumn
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
            object tvLocationsRoom: TcxGridDBColumn
              DataBinding.FieldName = 'Room'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvLocationsWall: TcxGridDBColumn
              Caption = 'Wall'
              DataBinding.FieldName = 'WallDirection'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvLocationsSection: TcxGridDBColumn
              DataBinding.FieldName = 'Section'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvLocationsDesignation: TcxGridDBColumn
              DataBinding.FieldName = 'Designation'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvLocationsSlot: TcxGridDBColumn
              DataBinding.FieldName = 'Slot'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
          end
          object lvLocations: TcxGridLevel
            GridView = tvLocations
          end
        end
      end
      object cbShapeID: TcxDBLookupComboBox
        Left = 86
        Top = 107
        DataBinding.DataField = 'ShapeID'
        DataBinding.DataSource = dsSKU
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
        TabOrder = 7
        Width = 75
      end
    end
  end
  object alDB: TActionList
    Images = dmCPProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 400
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
  object dsSKU: TDataSource
    DataSet = datSKU
    Left = 336
    Top = 185
  end
  object datSKU: TFDQuery
    AfterOpen = datSKUAfterOpen
    BeforePost = datSKUBeforePost
    AfterPost = datSKUAfterPost
    OnNewRecord = datSKUNewRecord
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CPSKUs'
      'WHERE ID = :SKUID')
    Left = 304
    Top = 185
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 213
      end>
  end
  object qryProducts: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',P.MaterialTypeID'
      #9',MT.Description AS MatertialType'
      #9',P.PricingGroupID'
      #9',P.CollectionID'
      #9',CL.Description AS Collection'
      #9',BM.Description AS ConstructionType'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      'FROM CPProducts P'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN CPMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN CPCollections CL ON CL.ID = P.CollectionID'
      
        #9'LEFT OUTER JOIN CPConstructionTypes BM ON BM.ID = P.Constructio' +
        'nTypeID'
      'WHERE P.ID = :ProductID')
    Left = 384
    Top = 113
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 5
      end>
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 416
    Top = 113
  end
  object qryShapes: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CPShapes'
      'ORDER BY Description')
    Left = 176
    Top = 265
  end
  object dsShapes: TDataSource
    DataSet = qryShapes
    Left = 208
    Top = 265
  end
  object datCosts: TFDQuery
    OnNewRecord = datCostsNewRecord
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CPSKUCosts'
      'WHERE SKUID = :SKUID')
    Left = 912
    Top = 148
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 213
      end>
  end
  object dsCosts: TDataSource
    DataSet = datCosts
    Left = 944
    Top = 148
  end
  object qryLocations: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' SL.ID'
      #9',SR.Description AS Room'
      #9',SW.Name AS Wall'
      #9',SDR.Description AS WallDirection'
      #9',SS.Description AS Section'
      #9',SD.Description AS Designation'
      #9',SLT.Description AS Slot'
      'FROM PLSKULocation PLL'
      #9'LEFT OUTER JOIN ShowroomLocation SL ON SL.ID = PLL.LocationID'
      #9'LEFT OUTER JOIN ShowroomRoom SR ON SR.ID = SL.RoomID'
      #9'LEFT OUTER JOIN ShowroomWall SW ON SW.ID = SL.WallID'
      
        #9'LEFT OUTER JOIN ShowroomDirection SDR ON SDR.ID = SW.DirectionI' +
        'D'
      #9'LEFT OUTER JOIN ShowroomSection SS ON SS.ID = SL.SectionID'
      
        #9'LEFT OUTER JOIN ShowroomDesignation SD ON SD.ID = SS.Designatio' +
        'nID'
      #9'LEFT OUTER JOIN ShowroomSlot SLT ON SLT.ID = SL.SlotID'
      'WHERE PLL.SKUID = :SKUID AND PLL.ProductLineID = 7 ')
    Left = 433
    Top = 386
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 473
    Top = 386
  end
  object qrySKUExists: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @VENDORID INT = :VendorID'
      'DECLARE @FINISHID INT = :FinishID'
      'DECLARE @ShapeID INT = :ShapeID'
      'DECLARE @ConstructionTypeID INT = :ConstructionTypeID'
      'DECLARE @COMMENTS VARCHAR(100) = :Comments'
      'DECLARE @LENGTH DECIMAL(10,3) = :Length'
      'DECLARE @WIDTH DECIMAL(10,3) = :Width'
      'DECLARE @THICKNESS VARCHAR(20) = :Thickness'
      'DECLARE @WASTEFACTOR DECIMAL(5,2) = :WasteFactor'
      'DECLARE @DISCONTINUED DATETIME  = :Discontinued'
      ''
      'IF LEN(@COMMENTS) = 0 OR @COMMENTS IS NULL'
      'BEGIN'
      #9'SET @COMMENTS = '#39#39
      'END '
      ''
      'SELECT COUNT(*) AS SKUCount'
      'FROM CPSKUs'
      'WHERE ProductID = @PRODUCTID AND'
      #9'VendorID = @VENDORID AND'
      #9'ISNULL(FinishID,0) = ISNULL(@FINISHID,0) AND'
      #9'ISNULL(ShapeID,0) = ISNULL(@ShapeID,0) AND'
      
        #9'ISNULL(ConstructionTypeID,0) = ISNULL(@ConstructionTypeID,0) AN' +
        'D'
      #9'ISNULL(Length,0) = ISNULL(@LENGTH,0) AND'
      #9'ISNULL(Width,0) = ISNULL(@WIDTH,0) AND'
      #9'Thickness = @THICKNESS AND'
      #9'ISNULL(WasteFactor,0) = ISNULL(@WASTEFACTOR,0) AND'
      #9'ISNULL(CAST(Comments AS VARCHAR(100)),'#39#39') = @COMMENTS --AND'
      
        '--'#9'ISNULL(CONVERT(VARCHAR(10),Discontinued, 120),0) = ISNULL(CON' +
        'VERT(VARCHAR(10),@DISCONTINUED, 120),0)'
      '')
    Left = 793
    Top = 282
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VENDORID'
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
        Name = 'ShapeID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ConstructionTypeID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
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
      end
      item
        Name = 'WASTEFACTOR'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DISCONTINUED'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qrySKUProductColors: TFDQuery
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'PC.ProductID'
      #9',PC.ColorID'
      #9',C.Description AS Color'
      'FROM CPProductColors PC'
      #9'INNER JOIN CPColors C ON C.ID = PC.ColorID'
      'WHERE PC.ProductID = :ProductID')
    Left = 200
    Top = 185
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsSKUProductColors: TDataSource
    DataSet = qrySKUProductColors
    Left = 230
    Top = 184
  end
end
