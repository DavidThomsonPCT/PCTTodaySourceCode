object frmTLSKUDEF: TfrmTLSKUDEF
  Left = 2104
  Top = 53
  Caption = 'SKU DEF'
  ClientHeight = 505
  ClientWidth = 1253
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
    Left = 738
    Top = 41
    Height = 464
    Align = alRight
    ExplicitLeft = 872
    ExplicitTop = 47
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1253
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label11: TLabel
      Left = 1022
      Top = 14
      Width = 87
      Height = 13
      Alignment = taRightJustify
      Caption = 'Discontinued Date'
      FocusControl = edtDiscontinued
    end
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
    object edtDiscontinued: TcxDBDateEdit
      Left = 1115
      Top = 11
      DataBinding.DataField = 'Discontinued'
      DataBinding.DataSource = dsSKU
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 1
      OnEnter = edtDiscontinuedEnter
      Width = 125
    end
  end
  object pnlRight: TPanel
    Left = 741
    Top = 41
    Width = 512
    Height = 464
    Align = alRight
    Caption = 'pnlRight'
    TabOrder = 1
    object pnlSKUCost: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 510
      Height = 462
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
        Height = 431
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
          Styles.ContentOdd = dmTLProducts.styOddRow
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
          object tvCostsBoxSize: TcxGridDBColumn
            Caption = 'Box Size (SqFt)'
            DataBinding.FieldName = 'BoxSize'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvCostsComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 225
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
    Width = 738
    Height = 464
    Align = alClient
    Caption = 'pnlMain'
    TabOrder = 2
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 736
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
      object Label16: TLabel
        Left = 375
        Top = 27
        Width = 42
        Height = 13
        Alignment = taRightJustify
        Caption = 'WallOnly'
        FocusControl = edtWallOnly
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
      object edtWallOnly: TcxDBTextEdit
        Left = 423
        Top = 24
        DataBinding.DataField = 'WallOnly'
        DataBinding.DataSource = dsProducts
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 175
      end
    end
    object pnlTLProducts: TJvCaptionPanel
      Left = 1
      Top = 118
      Width = 736
      Height = 345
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
        Left = 284
        Top = 83
        Width = 50
        Height = 13
        Caption = 'Comments'
        FocusControl = mComments
      end
      object Label7: TLabel
        Left = 114
        Top = 83
        Width = 33
        Height = 13
        Alignment = taRightJustify
        Caption = 'Length'
        FocusControl = edtLength
      end
      object Label8: TLabel
        Left = 119
        Top = 110
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'Width'
        FocusControl = edtWidth
      end
      object Label10: TLabel
        Left = 82
        Top = 137
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Waste Factor'
        FocusControl = edtWasteFactor
      end
      object Label3: TLabel
        Left = 522
        Top = 29
        Width = 27
        Height = 13
        Alignment = taRightJustify
        Caption = 'Finish'
        FocusControl = cbFinishID
      end
      object Label1: TLabel
        Left = 47
        Top = 29
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'Shape'
        FocusControl = cbShapeID
      end
      object Label2: TLabel
        Left = 52
        Top = 56
        Width = 25
        Height = 13
        Alignment = taRightJustify
        Caption = 'Color'
        FocusControl = cbColorID
      end
      object Label4: TLabel
        Left = 302
        Top = 56
        Width = 32
        Height = 13
        Alignment = taRightJustify
        Caption = 'Mosaic'
        FocusControl = edtWidth
      end
      object Label5: TLabel
        Left = 248
        Top = 29
        Width = 86
        Height = 13
        Alignment = taRightJustify
        Caption = 'Shape Description'
        FocusControl = edtLength
      end
      object mComments: TcxDBMemo
        Left = 340
        Top = 80
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsSKU
        TabOrder = 7
        Height = 80
        Width = 360
      end
      object edtLength: TcxDBCurrencyEdit
        Left = 153
        Top = 80
        DataBinding.DataField = 'Length'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        TabOrder = 2
        Width = 75
      end
      object edtWidth: TcxDBCurrencyEdit
        Left = 153
        Top = 107
        DataBinding.DataField = 'Width'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        TabOrder = 3
        Width = 75
      end
      object edtWasteFactor: TcxDBCurrencyEdit
        Left = 153
        Top = 134
        BeepOnEnter = False
        DataBinding.DataField = 'WasteFactor'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 6
        Width = 75
      end
      object cbFinishID: TcxDBLookupComboBox
        Left = 555
        Top = 26
        DataBinding.DataField = 'FinishID'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'FinishID'
        Properties.ListColumns = <
          item
            FieldName = 'Finish'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsFinishes
        TabOrder = 0
        Width = 145
      end
      object pnlLocation: TJvCaptionPanel
        Left = 1
        Top = 164
        Width = 728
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
        TabOrder = 8
        object grdLocations: TcxGrid
          Left = 1
          Top = 24
          Width = 720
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
            Styles.ContentOdd = dmTLProducts.styOddRow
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
        Left = 83
        Top = 26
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
        TabOrder = 4
        Width = 145
      end
      object cbColorID: TcxDBLookupComboBox
        Left = 83
        Top = 53
        DataBinding.DataField = 'ColorID'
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
        Properties.ListSource = dsColors
        TabOrder = 1
        Width = 145
      end
      object cbMosaic: TcxDBComboBox
        Left = 340
        Top = 53
        DataBinding.DataField = 'Mosaic'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          ''
          'Yes'
          'No')
        TabOrder = 5
        Width = 75
      end
      object edtShapeDescription: TcxDBTextEdit
        Left = 340
        Top = 26
        DataBinding.DataField = 'ShapeDescription'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        TabOrder = 9
        Width = 141
      end
    end
  end
  object alDB: TActionList
    Images = dmTLProducts.ButtonImageList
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
    Left = 248
    Top = 104
  end
  object datSKU: TFDQuery
    AfterOpen = datSKUAfterOpen
    BeforePost = datSKUBeforePost
    AfterPost = datSKUAfterPost
    OnNewRecord = datSKUNewRecord
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TLSKUs'
      'WHERE ID = :SKUID')
    Left = 248
    Top = 57
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 213
      end>
  end
  object qryProducts: TFDQuery
    Connection = dmTLProducts.conMPCS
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
      #9',BM.Description AS WallOnly'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      'FROM TLProducts P'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN TLMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN TLWallOnly BM ON BM.ID = P.WallOnlyID'
      'WHERE P.ID = :ProductID')
    Left = 456
    Top = 97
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
    Left = 488
    Top = 97
  end
  object qryFinishes: TFDQuery
    MasterSource = dsProducts
    MasterFields = 'VendorID'
    Connection = dmTLProducts.conMPCS
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      ''
      'SELECT F.ID AS FinishID'
      #9',F.Description AS Finish'
      
        #9',CAST((CASE WHEN PF.ProductID IS NULL THEN 0 ELSE 1 END) AS BIT' +
        ') AS HasFinish'
      'FROM TLFinishes F'
      
        #9'INNER JOIN (SELECT * FROM TLProductFinishes WHERE ProductID = @' +
        'PRODUCTID) PF ON PF.FinishID = F.ID'
      'ORDER BY F.Description')
    Left = 288
    Top = 441
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftString
        ParamType = ptInput
        Value = '71'
      end>
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 344
    Top = 441
  end
  object datCosts: TFDQuery
    OnNewRecord = datCostsNewRecord
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TLSKUCosts'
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
    Connection = dmTLProducts.conMPCS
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
      'WHERE PLL.SKUID = :SKUID AND PLL.ProductLineID = 5')
    Left = 409
    Top = 218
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
    Left = 417
    Top = 258
  end
  object qrySKUExists: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @SHAPEID INT = :ShapeID'
      'DECLARE @SHAPEDESCRIPTION VARCHAR(150) = :ShapeDescription'
      'DECLARE @COLORID INT = :ColorID'
      'DECLARE @FINISHID INT = :FinishID'
      'DECLARE @LENGTH DECIMAL(10,3) = :Length'
      'DECLARE @WIDTH DECIMAL(10,3) = :Width'
      'DECLARE @MOSAIC VARCHAR(3) = :Mosaic'
      'DECLARE @COMMENTS VARCHAR(250) = :Comments'
      ''
      'SELECT COUNT(*) AS SKUCount'
      'FROM TLSKUs'
      'WHERE ProductID = @PRODUCTID AND'
      #9'ISNULL(ShapeID,0) = ISNULL(@SHAPEID,0) AND'
      #9'ISNULL(ShapeDescription,'#39#39') = ISNULL(@SHAPEDESCRIPTION,'#39#39') AND'
      #9'ISNULL(ColorID,0) = ISNULL(@COLORID,0) AND'
      #9'ISNULL(FinishID,0) = ISNULL(@FINISHID,0) AND'
      #9'ISNULL(Length,0) = ISNULL(@LENGTH,0) AND'
      #9'ISNULL(Width,0) = ISNULL(@WIDTH,0) AND'
      #9'ISNULL(Mosaic,'#39#39') = ISNULL(@MOSAIC,'#39#39') AND'
      
        #9'ISNULL(CAST(Comments AS VARCHAR(250)),'#39#39') = ISNULL(@COMMENTS,'#39#39 +
        ')')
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
      end
      item
        Name = 'COLORID'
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
        Name = 'MOSAIC'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryShapes: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TLShapes'
      'ORDER BY Description')
    Left = 563
    Top = 249
  end
  object dsShapes: TDataSource
    DataSet = qryShapes
    Left = 595
    Top = 249
  end
  object qryColors: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TLColors'
      'ORDER BY Description')
    Left = 563
    Top = 281
  end
  object dsColors: TDataSource
    DataSet = qryColors
    Left = 595
    Top = 281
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
    Left = 576
    Top = 101
    ParamData = <
      item
        Name = 'SHAPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
  end
end
