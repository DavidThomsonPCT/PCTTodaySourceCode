object frmCalDoorsDEF: TfrmCalDoorsDEF
  Left = 1201
  Top = 173
  Caption = 'Options Pricing Data Entry Form'
  ClientHeight = 797
  ClientWidth = 623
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
  object pnlItem: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 623
    Height = 352
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Item Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object gbItemInfo: TGroupBox
      Left = 1
      Top = 24
      Width = 615
      Height = 144
      Align = alTop
      TabOrder = 0
      object lblDescription: TLabel
        Left = 5
        Top = 64
        Width = 53
        Height = 13
        Alignment = taRightJustify
        Caption = 'Description'
      end
      object lblTerminology: TLabel
        Left = 8
        Top = 37
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Door Style'
      end
      object lblOPID: TLabel
        Left = 218
        Top = 10
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'ID #'
      end
      object Label13: TLabel
        Left = 32
        Top = 10
        Width = 24
        Height = 13
        Alignment = taRightJustify
        Caption = 'Type'
      end
      object Label3: TLabel
        Left = 341
        Top = 10
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Construction'
      end
      object Label4: TLabel
        Left = 376
        Top = 37
        Width = 26
        Height = 13
        Alignment = taRightJustify
        Caption = 'Panel'
      end
      object Label11: TLabel
        Left = 351
        Top = 64
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Style Sizes'
      end
      object Label5: TLabel
        Left = 363
        Top = 91
        Width = 39
        Height = 13
        Alignment = taRightJustify
        Caption = 'Rail Size'
      end
      object Label12: TLabel
        Left = 323
        Top = 119
        Width = 79
        Height = 13
        Alignment = taRightJustify
        Caption = 'Applied Moldings'
      end
      object Label14: TLabel
        Left = 495
        Top = 119
        Width = 67
        Height = 13
        Caption = 'Pricing Sheets'
      end
      object memDescription: TcxDBMemo
        Left = 64
        Top = 61
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsOptions
        TabOrder = 3
        Height = 72
        Width = 229
      end
      object edtTerminology: TcxDBTextEdit
        Left = 64
        Top = 34
        DataBinding.DataField = 'Terminology'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 229
      end
      object edOPID: TcxDBTextEdit
        Left = 246
        Top = 7
        TabStop = False
        DataBinding.DataField = 'OPID'
        DataBinding.DataSource = dsOptions
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 47
      end
      object cbType: TcxDBLookupComboBox
        Left = 64
        Top = 7
        DataBinding.DataField = 'Type'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'Type'
        Properties.ListColumns = <
          item
            FieldName = 'Type'
          end>
        Properties.ListOptions.AnsiSort = True
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsTypes
        TabOrder = 1
        Width = 101
      end
      object cbCalDoorConstructionID: TcxDBLookupComboBox
        Left = 408
        Top = 7
        DataBinding.DataField = 'CalDoorConstructionID'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsConstructions
        TabOrder = 4
        Width = 200
      end
      object cbCalDoorPanelID: TcxDBLookupComboBox
        Left = 408
        Top = 34
        DataBinding.DataField = 'CalDoorPanelID'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPanels
        TabOrder = 5
        Width = 200
      end
      object cbCalDoorAppliedMoldings: TcxDBImageComboBox
        Left = 408
        Top = 115
        DataBinding.DataField = 'CalDoorAppliedMoldings'
        DataBinding.DataSource = dsOptions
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
        TabOrder = 8
        Width = 70
      end
      object cbCalDoorStyleSizesID: TcxDBLookupComboBox
        Left = 408
        Top = 61
        DataBinding.DataField = 'CalDoorStyleSizesID'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsStyleSizes
        TabOrder = 6
        Width = 200
      end
      object cbCalDoorRailSizesID: TcxDBLookupComboBox
        Left = 408
        Top = 88
        DataBinding.DataField = 'CalDoorRailSizesID'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsRailSizes
        TabOrder = 7
        Width = 200
      end
    end
    object gbRequirements: TGroupBox
      Left = 312
      Top = 174
      Width = 300
      Height = 171
      Caption = 'Requirements'
      TabOrder = 1
      object memRequirements: TcxDBRichEdit
        Left = 2
        Top = 15
        Align = alClient
        DataBinding.DataField = 'Requirements'
        DataBinding.DataSource = dsOptions
        ParentShowHint = False
        PopupMenu = popRichEdits
        Properties.ReadOnly = False
        ShowHint = False
        TabOrder = 0
        Height = 154
        Width = 296
      end
    end
    object gbGrids: TGroupBox
      Left = 1
      Top = 173
      Width = 300
      Height = 172
      Caption = 'Tips && Tricks'
      TabOrder = 2
      object memTips: TcxDBRichEdit
        Left = 2
        Top = 15
        Align = alClient
        DataBinding.DataField = 'Tips'
        DataBinding.DataSource = dsOptions
        ParentShowHint = False
        PopupMenu = popRichEdits
        Properties.ReadOnly = False
        ShowHint = False
        TabOrder = 0
        Height = 155
        Width = 296
      end
    end
  end
  object pnlVendor: TJvCaptionPanel
    Left = 0
    Top = 609
    Width = 623
    Height = 188
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Manufacturer/Distributor Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblVendor: TLabel
      Left = 32
      Top = 29
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Manufacturer'
    end
    object lblVendorDesc: TLabel
      Left = 22
      Top = 108
      Width = 78
      Height = 13
      Alignment = taRightJustify
      Caption = 'Item Description'
    end
    object lblVendorPart: TLabel
      Left = 397
      Top = 29
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Mfg Part'
    end
    object Label6: TLabel
      Left = 47
      Top = 56
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Distributor'
    end
    object Label7: TLabel
      Left = 24
      Top = 83
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Item Lead Time'
    end
    object Label8: TLabel
      Left = 236
      Top = 83
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Dist. Stock Item'
    end
    object Label9: TLabel
      Left = 457
      Top = 57
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Item Cost'
    end
    object Label10: TLabel
      Left = 413
      Top = 83
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'Item Cost Updated'
    end
    object edVendorPart: TcxDBTextEdit
      Left = 443
      Top = 26
      DataBinding.DataField = 'VendorPartNum'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 170
    end
    object memVendorDesc: TcxDBMemo
      Left = 103
      Top = 107
      DataBinding.DataField = 'VendorDescription'
      DataBinding.DataSource = dsOptions
      TabOrder = 7
      Height = 68
      Width = 510
    end
    object edVendor: TcxDBTextEdit
      Left = 103
      Top = 26
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 261
    end
    object edDist: TcxDBTextEdit
      Left = 103
      Top = 53
      DataBinding.DataField = 'Distributor'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 261
    end
    object edDistLeadTime: TcxDBTextEdit
      Left = 103
      Top = 80
      DataBinding.DataField = 'Dist_LeadTime'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 120
    end
    object cbDistStock: TcxDBComboBox
      Left = 314
      Top = 80
      DataBinding.DataField = 'Dist_Stock'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'YES'
        'NO')
      TabOrder = 3
      Width = 50
    end
    object edDistCost: TcxDBTextEdit
      Left = 510
      Top = 53
      DataBinding.DataField = 'Dist_Cost'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 103
    end
    object edDistCostDate: TcxDBDateEdit
      Left = 510
      Top = 80
      DataBinding.DataField = 'Dist_CostDate'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      TabOrder = 6
      Width = 103
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 393
    Width = 623
    Height = 216
    Align = alTop
    TabOrder = 2
    object pnlMisc: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 336
      Height = 214
      Align = alLeft
      AutoDrag = False
      Buttons = []
      Caption = 'Pricing Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdPrices: TcxGrid
        Left = 1
        Top = 24
        Width = 328
        Height = 183
        Align = alClient
        TabOrder = 0
        object tvPrices: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvPricesEditing
          DataController.DataSource = dsWoodTypePrices
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'WoodTypeID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvPricesWoodTypeID
            end>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to select Wood Type'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptionsPricing.styOddRow
          object tvPricesWoodTypeID: TcxGridDBColumn
            Caption = 'Wood Type'
            DataBinding.FieldName = 'WoodTypeID'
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
            Properties.ListSource = dsWoodTypes
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 194
          end
          object tvPricesPrice: TcxGridDBColumn
            Caption = 'Sqft Cost'
            DataBinding.FieldName = 'Price'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvPricesID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPricesOPID: TcxGridDBColumn
            DataBinding.FieldName = 'OPID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPricesPricingSheetID: TcxGridDBColumn
            Caption = 'Pricing Sheet ID'
            DataBinding.FieldName = 'PricingSheetID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
        end
        object lvPrices: TcxGridLevel
          GridView = tvPrices
        end
      end
    end
    object gbDims: TGroupBox
      Left = 367
      Top = 38
      Width = 221
      Height = 139
      Caption = 'Dimensions'
      TabOrder = 1
      object Label1: TLabel
        Left = 30
        Top = 62
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'Width'
      end
      object lblHeight: TLabel
        Left = 27
        Top = 27
        Width = 31
        Height = 13
        Alignment = taRightJustify
        Caption = 'Height'
      end
      object lblDepth: TLabel
        Left = 29
        Top = 97
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'Depth'
      end
      object edWidth: TcxDBTextEdit
        Left = 64
        Top = 59
        DataBinding.DataField = 'Width'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 105
      end
      object edHeight: TcxDBTextEdit
        Left = 64
        Top = 24
        DataBinding.DataField = 'Height'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 0
        Width = 105
      end
      object edDepth: TcxDBTextEdit
        Left = 64
        Top = 94
        DataBinding.DataField = 'Depth'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 105
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 623
    Height = 41
    Align = alTop
    TabOrder = 3
    DesignSize = (
      623
      41)
    object Label2: TLabel
      Left = 444
      Top = 14
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      Caption = 'Discontinued'
      ExplicitLeft = 678
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOptionsPricing.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
    object edtDiscontinued: TcxDBDateEdit
      Left = 510
      Top = 11
      Anchors = [akTop, akRight]
      DataBinding.DataField = 'Discontinued'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 1
      Width = 100
    end
  end
  object datOptions: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    AfterOpen = datOptionsAfterOpen
    CommandText = 'SELECT *'#13#10'FROM OptionsPricing'#13#10'WHERE OPID = :OPID'
    Parameters = <
      item
        Name = 'OPID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 1190000c
      end>
    Left = 224
    Top = 143
  end
  object dsOptions: TDataSource
    DataSet = datOptions
    Left = 281
    Top = 143
  end
  object alDB: TActionList
    Images = dmOptionsPricing.imgList
    OnUpdate = alDBUpdate
    Left = 240
    Top = 16
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datWoodTypePrices: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datWoodTypePricesNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',OPID'#13#10#9',PricingSheetID'#13#10#9',WoodTypeID'#13#10'FROM OptionPr' +
      'icingWoodTypes'#13#10'WHERE OPID =  :OPID'
    Parameters = <
      item
        Name = 'OPID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 81
    Top = 469
    object datWoodTypePricesID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datWoodTypePricesOPID: TIntegerField
      FieldName = 'OPID'
    end
    object datWoodTypePricesPricingSheetID: TIntegerField
      FieldName = 'PricingSheetID'
    end
    object datWoodTypePricesWoodTypeID: TIntegerField
      FieldName = 'WoodTypeID'
    end
    object datWoodTypePricesPrice: TCurrencyField
      FieldKind = fkLookup
      FieldName = 'Price'
      LookupDataSet = qryPricingSheet
      LookupKeyFields = 'WoodTypeID'
      LookupResultField = 'Price'
      KeyFields = 'WoodTypeID'
      Lookup = True
    end
  end
  object dsWoodTypePrices: TDataSource
    DataSet = datWoodTypePrices
    Left = 81
    Top = 525
  end
  object FontDialog1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Left = 378
    Top = 286
  end
  object popRichEdits: TPopupMenu
    Left = 406
    Top = 286
    object mitmFormatText: TMenuItem
      Caption = 'Format Text'
      OnClick = mitmFormatTextClick
    end
  end
  object qryConstructions: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM CalDoorConstructions'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 488
    Top = 241
  end
  object dsConstructions: TDataSource
    DataSet = qryConstructions
    Left = 520
    Top = 241
  end
  object qryPanels: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM CalDoorPanels'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 488
    Top = 273
  end
  object dsPanels: TDataSource
    DataSet = qryPanels
    Left = 520
    Top = 273
  end
  object qryWoodTypes: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM CalDoorWoodTypes'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 264
    Top = 473
  end
  object dsWoodTypes: TDataSource
    DataSet = qryWoodTypes
    Left = 296
    Top = 473
  end
  object qryStyleSizes: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM CalDoorStyleSizes'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 488
    Top = 305
  end
  object dsStyleSizes: TDataSource
    DataSet = qryStyleSizes
    Left = 520
    Top = 305
  end
  object qryRailSizes: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM CalDoorRailSizes'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 488
    Top = 337
  end
  object dsRailSizes: TDataSource
    DataSet = qryRailSizes
    Left = 520
    Top = 337
  end
  object dsTypes: TDataSource
    DataSet = qryTypes
    Left = 161
    Top = 278
  end
  object qryTypes: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM OptionsPricing_Type '#13#10'ORDER BY Type'
    Parameters = <>
    Left = 121
    Top = 279
  end
  object qryPricingSheet: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterScroll = qryPricingSheetAfterScroll
    CommandText = 
      'SELECT CPS.ID'#13#10#9',CPS.CalDoorConstructionID'#13#10#9',CPS.CalDoorPanelID' +
      #13#10#9',CPS.CalDoorRailSizesID'#13#10#9',CPS.CalDoorStyleSizesID'#13#10#9',CPS.Cal' +
      'DoorAppliedMoldings'#13#10#9',CPS.EffectiveDate'#13#10#9',CP.WoodTypeID'#13#10#9',CP.' +
      'Price'#13#10'FROM CalDoorPricingSheets CPS'#13#10#9'INNER JOIN CalDoorPrices ' +
      'CP ON CP.PricingSheetID = CPS.ID'#13#10'WHERE '#13#10#9'CPS.CalDoorConstructi' +
      'onID = :CalDoorConstructionID'#13#10#9'AND CPS.CalDoorPanelID = :CalDoo' +
      'rPanelID'#13#10#9'AND CPS.CalDoorRailSizesID =:CalDoorRailSizesID'#13#10#9'AND' +
      ' CPS.CalDoorStyleSizesID = :CalDoorStyleSizesID'#13#10#9'AND CPS.CalDoo' +
      'rAppliedMoldings = :CalDoorAppliedMoldings'
    DataSource = dsOptions
    IndexFieldNames = 
      'CalDoorConstructionID;CalDoorPanelID;CalDoorRailSizesID;CalDoorS' +
      'tyleSizesID;CalDoorAppliedMoldings'
    MasterFields = 
      'CalDoorConstructionID;CalDoorPanelID;CalDoorRailSizesID;CalDoorS' +
      'tyleSizesID;CalDoorAppliedMoldings'
    Parameters = <
      item
        Name = 'CalDoorConstructionID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'CalDoorPanelID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'CalDoorRailSizesID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'CalDoorStyleSizesID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'CalDoorAppliedMoldings'
        Attributes = [paNullable]
        DataType = ftBoolean
        NumericScale = 255
        Precision = 255
        Size = 2
        Value = Null
      end>
    Left = 488
    Top = 87
  end
  object dsPricingSheet: TDataSource
    DataSet = qryPricingSheet
    Left = 520
    Top = 87
  end
end
