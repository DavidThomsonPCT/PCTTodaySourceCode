object frmWDSKUDEF: TfrmWDSKUDEF
  Left = 2104
  Top = 53
  Caption = 'SKU DEF'
  ClientHeight = 505
  ClientWidth = 1340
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1340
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
  object pnlRight: TPanel
    Left = 828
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
          Styles.ContentOdd = dmWDProducts.styOddRow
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
    Width = 616
    Height = 464
    Align = alClient
    Caption = 'pnlMain'
    TabOrder = 2
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 614
      Height = 114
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
      object Label16: TLabel
        Left = 356
        Top = 27
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'MFG Process'
        FocusControl = edtMFGProcess
      end
      object Label4: TLabel
        Left = 88
        Top = 83
        Width = 36
        Height = 13
        Alignment = taRightJustify
        Caption = 'Species'
        FocusControl = edtSpecies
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
      object edtMFGProcess: TcxDBTextEdit
        Left = 423
        Top = 24
        DataBinding.DataField = 'MFGProcess'
        DataBinding.DataSource = dsProducts
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 175
      end
      object edtSpecies: TcxDBTextEdit
        Left = 130
        Top = 80
        DataBinding.DataField = 'Species'
        DataBinding.DataSource = dsProducts
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 200
      end
    end
    object pnlWDProducts: TJvCaptionPanel
      Left = 1
      Top = 115
      Width = 614
      Height = 348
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
        Left = 267
        Top = 78
        Width = 50
        Height = 13
        Caption = 'Comments'
        FocusControl = mComments
      end
      object Label7: TLabel
        Left = 24
        Top = 56
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'Length Min.'
        FocusControl = edtMinLength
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
        Left = 380
        Top = 29
        Width = 87
        Height = 13
        Alignment = taRightJustify
        Caption = 'Discontinued Date'
        FocusControl = edtDiscontinued
      end
      object Label2: TLabel
        Left = 53
        Top = 29
        Width = 27
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sizing'
        FocusControl = edtMaxLength
      end
      object Label3: TLabel
        Left = 168
        Top = 56
        Width = 24
        Height = 13
        Alignment = taRightJustify
        Caption = 'Max.'
        FocusControl = edtMaxLength
      end
      object Label1: TLabel
        Left = 34
        Top = 110
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'Thickness'
        FocusControl = edtThickness
      end
      object mComments: TcxDBMemo
        Left = 323
        Top = 78
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsSKU
        TabOrder = 6
        Height = 80
        Width = 275
      end
      object edtMinLength: TcxDBCurrencyEdit
        Left = 86
        Top = 53
        DataBinding.DataField = 'MinLength'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 1
        Width = 70
      end
      object edtWidth: TcxDBCurrencyEdit
        Left = 86
        Top = 80
        DataBinding.DataField = 'Width'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 3
        Width = 70
      end
      object edtWasteFactor: TcxDBCurrencyEdit
        Left = 86
        Top = 134
        DataBinding.DataField = 'WasteFactor'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 5
        Width = 75
      end
      object edtDiscontinued: TcxDBDateEdit
        Left = 473
        Top = 26
        DataBinding.DataField = 'Discontinued'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 7
        OnEnter = edtDiscontinuedEnter
        Width = 125
      end
      object pnlLocation: TJvCaptionPanel
        Left = 1
        Top = 164
        Width = 606
        Height = 177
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
          Width = 598
          Height = 146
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
            Styles.ContentOdd = dmWDProducts.styOddRow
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
      object edtMaxLength: TcxDBCurrencyEdit
        Left = 198
        Top = 53
        DataBinding.DataField = 'MaxLength'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 2
        Width = 70
      end
      object cbSizing: TcxDBComboBox
        Left = 86
        Top = 26
        DataBinding.DataField = 'Sizing'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Exact'
          'Various')
        TabOrder = 0
        Width = 121
      end
      object edtThickness: TcxDBCurrencyEdit
        Left = 86
        Top = 107
        DataBinding.DataField = 'Thickness'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 4
        Width = 70
      end
    end
  end
  object pnlFinishes: TJvCaptionPanel
    Left = 616
    Top = 41
    Width = 212
    Height = 464
    Align = alRight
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
    TabOrder = 3
    object grdFinishes: TcxGrid
      Left = 1
      Top = 24
      Width = 204
      Height = 433
      Align = alClient
      TabOrder = 0
      object tvFinishes: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProductFinishes
        DataController.KeyFieldNames = 'FinishID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWDProducts.styOddRow
        object tvFinishesProductID: TcxGridDBColumn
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
        object tvFinishesFinishID: TcxGridDBColumn
          Caption = 'Finish Attribute ID'
          DataBinding.FieldName = 'FinishAttributeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFinishesFinishAttribute: TcxGridDBColumn
          Caption = 'Finish Attribute'
          DataBinding.FieldName = 'FinishAttribute'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 165
        end
      end
      object lvFinishes: TcxGridLevel
        GridView = tvFinishes
      end
    end
  end
  object alDB: TActionList
    Images = dmWDProducts.ButtonImageList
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
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',ProductID'
      #9',VendorID'
      #9',Comments'
      #9',Sizing'
      #9',MinLength'
      #9',MaxLength'
      #9',Width'
      #9',Thickness'
      #9',WasteFactor'
      #9',Discontinued'
      'FROM WDSKUs'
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
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',P.PricingGroupID'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      #9',S.MFGProcess'
      #9',S.Description AS Species'
      'FROM WDProducts P'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN WDSpecies S ON S.ID = P.SpeciesID'
      'WHERE P.ID = :ProductID')
    Left = 464
    Top = 65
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
    Left = 504
    Top = 65
  end
  object datCosts: TFDQuery
    OnNewRecord = datCostsNewRecord
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM WDSKUCosts'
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
    Left = 976
    Top = 148
  end
  object qryLocations: TFDQuery
    Connection = dmWDProducts.conMPCS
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
      'WHERE PLL.SKUID = :SKUID AND PLL.ProductLineID = 6')
    Left = 297
    Top = 394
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
    Left = 353
    Top = 394
  end
  object qrySKUExists: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @VENDORID INT = :VendorID'
      'DECLARE @COMMENTS VARCHAR(100) = :Comments'
      'DECLARE @SIZING VARCHAR(10) = :Sizing'
      'DECLARE @MINLENGTH DECIMAL(10,3) = :MinLength'
      'DECLARE @MAXLENGTH DECIMAL(10,3) = :MaxLength'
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
      'FROM WDSKUs'
      'WHERE ProductID = @PRODUCTID AND'
      #9'VendorID = @VENDORID AND'
      #9'ISNULL(CAST(Comments AS VARCHAR(100)),'#39#39') = @COMMENTS AND'
      #9'ISNULL(Sizing,'#39#39') = @SIZING AND'
      #9'ISNULL(MinLength,0) = ISNULL(@MINLENGTH,0) AND'
      #9'ISNULL(MaxLength,0) = ISNULL(@MAXLENGTH,0) AND'
      #9'ISNULL(Width,0) = ISNULL(@WIDTH,0) AND'
      #9'ISNULL(Thickness,'#39#39') = @THICKNESS AND'
      #9'ISNULL(WasteFactor,0) = ISNULL(@WASTEFACTOR,0) '
      
        '--'#9'ISNULL(CONVERT(VARCHAR(10),Discontinued, 120),0) = ISNULL(CON' +
        'VERT(VARCHAR(10),@DISCONTINUED, 120),0)'
      '')
    Left = 81
    Top = 394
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
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SIZING'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MINLENGTH'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MAXLENGTH'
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
  object qryProductFinishes: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PF.ProductID'
      #9',PF.FinishAttributeID'
      #9',F.Description AS FinishAttribute'
      'FROM WDProductFinishAttributes PF'
      #9'INNER JOIN WDFinishAttributes F ON F.ID = PF.FinishAttributeID'
      'WHERE ProductID = :ProductID')
    Left = 689
    Top = 138
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsProductFinishes: TDataSource
    DataSet = qryProductFinishes
    Left = 689
    Top = 194
  end
end
